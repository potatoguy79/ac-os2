#!/bin/bash
# Puts AC OS2 on a Rabbit R1, from a Mac or a Linux PC. Start it with install-mac.command or install-linux.sh.
cd "$(dirname "$0")" || exit 1
HERE="$PWD"; WORK="$HERE/../downloads"; mkdir -p "$WORK/apps" "$WORK/voice"; LOG="$WORK/log.txt"; MAC=; [ "$(uname)" = Darwin ] && MAC=1
FINAL=0bdcc8d1cf8f4cacd83851292a76a47e24666b531011e346c1e77631d4a2c029; SYS="$WORK/acos2-system.img"
b=$'\033[1m'; g=$'\033[32m'; y=$'\033[33m'; r=$'\033[31m'; n=$'\033[0m'
say() { echo "$*"; echo "$*" >> "$LOG"; }
step() { echo; say "${b}$*${n}"; }
ok() { say "${g}  Done.${n}"; }
die() { echo; say "${r}$*${n}"; echo; echo "It's safe to run this again: it carries on from where it stopped."; echo "Stuck? guide/problems.md has the usual fixes. The details are in downloads/log.txt."; exit 1; }
enter() { printf '%s' "$1"; read -r _; }
sum() { if [ -n "$MAC" ]; then shasum -a 256 "$1"; else sha256sum "$1"; fi | cut -d' ' -f1; }
echo "--- $(date) $(uname -a)" >> "$LOG"

if [ -z "$MAC" ]; then
  case "$(uname -m)" in x86_64|amd64) ;; *) [ -n "$ACOS_TEST" ] || die "This needs a normal PC (Intel or AMD). Google doesn't make the USB tool for this kind of computer." ;; esac
  for t in curl unzip perl gzip; do command -v $t >/dev/null || die "Your computer is missing '$t'. On Ubuntu or Mint, type:  sudo apt install $t"; done
fi

# get NAME ADDRESS SHA FILE: downloads it, unless it's already here and whole
get() {
  [ -f "$4" ] && [ "$(sum "$4")" = "$3" ] && return 0
  local i got; for i in 1 2 3 4 5; do
    curl -fL --retry 5 --retry-delay 3 -C - --progress-bar -o "$4.part" "$2" && got=1 || { got=0; sleep 3; }   # what did arrive stays, and the next try goes on from there
    [ -f "$4.part" ] || continue
    if [ "$(sum "$4.part")" = "$3" ]; then mv "$4.part" "$4"; return 0; fi
    [ "$got" = 1 ] && { say "  That download came out damaged. Trying again."; rm -f "$4.part"; }
  done; return 1
}

clear 2>/dev/null
echo "${b}AC OS2 for the Rabbit R1${n}"
echo
echo "This takes about 45 minutes. Most of that is downloading, and you can do something else meanwhile."
echo
echo "Before you start, know that this:"
echo "  - deletes everything that's on the R1 now"
echo "  - takes rabbitOS off it (you can put it back, see guide/go-back.md)"
echo "  - ends the R1's warranty"
echo
if [ -z "$ACOS_TEST" ]; then
  printf 'Type yes and press Return to go on: '; read -r a; case "$a" in yes|Yes|YES|y) ;; *) echo "OK, nothing was changed."; exit 0 ;; esac
  echo; printf 'Your first name, so it can say good morning (or just press Return): '; read -r NAME; NAME=$(printf '%s' "$NAME" | tr -cd "A-Za-z0-9 .-" | cut -c1-24)
fi

# ---- 1. Everything it needs -----------------------------------------------------------------------
step "1 of 5  Downloading"
free=$(df -Pk "$WORK" | awk 'NR==2 {print int($4/1048576)}')
[ -f "$SYS" ] || [ "${free:-0}" -ge 10 ] || die "Your computer needs 10 GB of free space, and it has $free GB. Make some room and run this again."
T="$WORK/platform-tools"
if [ ! -x "$T/fastboot" ]; then
  say "  Google's USB tool"; os=linux; [ -n "$MAC" ] && os=darwin
  curl -fL --retry 5 --progress-bar -o "$WORK/tools.zip" "https://dl.google.com/android/repository/platform-tools-latest-$os.zip" || die "Couldn't download Google's USB tool. Is the internet working?"
  (cd "$WORK" && unzip -qo tools.zip && rm -f tools.zip) || die "Couldn't open Google's USB tool."
fi
FB="$T/fastboot"; ADB="$T/adb"
link() { grep "^$1|" links.txt; }
say "  The latest AC OS2 apps"
curl -fsL --retry 5 -o "$WORK/latest.json" https://raw.githubusercontent.com/potatoguy79/acos2-updates/main/acos2.json || die "Couldn't reach GitHub. Is the internet working?"
perl -0777 -ne 'while (/"package":\s*"([\w.]+)",\s*"url":\s*"(https:[^"]+)",\s*"sha256":\s*"([0-9a-f]{64})"/g) { print "$1|$2|$3\n" }' "$WORK/latest.json" > "$WORK/apps.txt"
grep -q '^os.ac.shell|' "$WORK/apps.txt" || die "The list of apps came out wrong. Try again in a few minutes."
while IFS='|' read -r p u s; do get "$p" "$u" "$s" "$WORK/apps/$p.apk" </dev/null || die "Couldn't download $p."; done < "$WORK/apps.txt"
if [ -z "$ACOS_SKIP_VOICE" ]; then say "  Jarvis's voice (400 MB)"
  for f in duration_predictor text_encoder vector_estimator vocoder; do l=$(link $f.onnx); get $f "$(echo "$l" | cut -d'|' -f2)" "$(echo "$l" | cut -d'|' -f3)" "$WORK/voice/$f.onnx" || { say "${y}  Couldn't download it. Jarvis will use Android's plain voice instead.${n}"; rm -f "$WORK/voice/"*; break; }; done; fi
if [ -f "$SYS" ] && [ "$(sum "$SYS")" = "$FINAL" ]; then say "  The system is already here"
else
  say "  Android itself (1.4 GB)"; l=$(link android.img.gz); get android "$(echo "$l" | cut -d'|' -f2)" "$(echo "$l" | cut -d'|' -f3)" "$WORK/android.img.gz" || die "Couldn't download Android. SourceForge is sometimes slow; try again in a while."
  say "  Putting the system together (a few minutes)"
  gzip -dc "$WORK/android.img.gz" > "$WORK/android.img" || die "Couldn't unpack Android. Is the disk full?"
  gzip -dc system.data.gz > "$WORK/system.data" && perl build.pl "$WORK/android.img" system.map "$WORK/system.data" "$SYS" || die "Couldn't put the system together. Is the disk full?"
  [ "$(sum "$SYS")" = "$FINAL" ] || { rm -f "$SYS"; die "The system didn't come out right, so it won't be used. Run this again."; }
  rm -f "$WORK/android.img" "$WORK/system.data" "$WORK/android.img.gz"
fi
ok; [ "$ACOS_TEST" = build ] && exit 0

# ---- 2. The R1 in its install mode ----------------------------------------------------------------
var() { "$FB" getvar "$1" 2>&1 | tr -d '\r' | sed -n "s/^$1: *//p" | head -1; }
there() { "$FB" devices 2>/dev/null | grep -q fastboot; }
run() { "$FB" "$@" 2>&1 | tee -a "$LOG"; return "${PIPESTATUS[0]}"; }
mode() { # gets the R1 into FASTBOOT
  there && return 0
  echo; echo "  Unplug the R1 and turn it off (hold the side button, then choose power off)."
  enter "  Is it off and unplugged? Press Return. "
  echo; echo "  ${b}Now plug the R1 into this computer.${n}"; echo "  Waiting for it. It can take a couple of tries: if nothing happens in 30 seconds, unplug it, make sure it's off, and plug it in again."
  local mm=; if [ -z "$MAC" ] && command -v systemctl >/dev/null && systemctl is-active -q ModemManager 2>/dev/null; then mm=1; systemctl stop ModemManager; fi
  perl knock.pl 600 & local k=$!; local i=0; while [ $i -lt 660 ]; do there && break; i=$((i+1)); sleep 1; done; kill $k 2>/dev/null; wait $k 2>/dev/null; [ -n "$mm" ] && systemctl start ModemManager
  there || die "The R1 didn't answer. Look at \"It never sees my R1\" in guide/problems.md."
  say "${g}  Found it.${n} It should say FASTBOOT on its screen."
}
online() { "$ADB" devices 2>/dev/null | grep -qE "	device$"; }
installed() { online && "$ADB" shell ls /system/product/priv-app/ACShell/ACShell.apk >/dev/null 2>&1; }

"$ADB" start-server >> "$LOG" 2>&1
if installed; then step "2 to 4  AC OS2's system is already on this R1, so I'll go straight to the apps"
else
  step "2 of 5  Connecting to the R1"
  mode; [ "$("$FB" devices | grep -c fastboot)" = 1 ] || die "There's more than one device plugged in. Unplug everything but the R1."
  [ "$(var is-userspace)" = yes ] && { run reboot bootloader >/dev/null; sleep 8; mode; }
  prod=$(var product); echo "product $prod, slot $(var current-slot), unlocked $(var unlocked), $(var version-bootloader)" >> "$LOG"
  case "$prod" in *k65v1*|*r1*|*R1*|*k65*) ;; *) say "${y}  This says it's a '$prod', which doesn't sound like a Rabbit R1.${n}"; printf '  Type yes only if it really is an R1: '; read -r a; [ "$a" = yes ] || die "Stopped. Nothing was changed." ;; esac

  # ---- 3. Unlocking -------------------------------------------------------------------------------
  step "3 of 5  Unlocking"
  if [ "$(var unlocked)" != yes ]; then
    can=$("$FB" flashing get_unlock_ability 2>&1 | tee -a "$LOG" | grep -oE 'unlock_ability *[:=] *[0-9]+' | grep -oE '[0-9]+$')
    [ "$can" != 0 ] || die "Rabbit hasn't allowed this R1 to be unlocked yet. Go back to step 1 of the guide (\"Ask Rabbit to unlock it\"), leave the R1 on and on Wi-Fi for a few minutes, then run this again."
    echo "  From here on, what's on the R1 is deleted."; printf '  Type yes to unlock it: '; read -r a; [ "$a" = yes ] || die "Stopped. Nothing was changed."
    echo "  Look at the R1. If it asks something, press the side button to say yes."
    run flashing unlock; i=0; gone=0; while [ $i -lt 60 ] && [ $gone -lt 6 ]; do if there; then gone=0; [ "$(var unlocked)" = yes ] && break; else gone=$((gone+1)); fi; i=$((i+1)); sleep 2; done
    there || { echo "  The R1 restarted. That's normal."; mode; }
    [ "$(var unlocked)" = yes ] || die "It's still locked. Run this again, and watch the R1's screen for a question."
  fi; ok

  # ---- 4. The system ------------------------------------------------------------------------------
  step "4 of 5  Installing (about 10 minutes, leave it plugged in)"
  slot=$(var current-slot); slot=${slot#_}; case "$slot" in a|b) ;; *) die "The R1 didn't say which half of its storage it uses ('$slot'), so nothing was written." ;; esac
  case "$(var snapshot-update-status)" in *merging*) die "rabbitOS is still finishing an update, so nothing was written. Look at \"An update is in the way\" in guide/problems.md." ;; esac
  run --disable-verity --disable-verification flash vbmeta vbmeta.img || die "Couldn't write to the R1. Nothing important has changed yet; try another cable or USB port and run this again."
  run erase userdata; run erase md_udc
  run reboot fastboot; sleep 5; i=0; while [ $i -lt 90 ]; do there && [ "$(var is-userspace)" = yes ] && break; i=$((i+1)); sleep 1; done
  [ "$(var is-userspace)" = yes ] || die "The R1 didn't get to the next part. Run this again."
  case "$(var snapshot-update-status)" in ''|none) ;; snapshotted) run snapshot-update cancel || die "A rabbitOS update is in the way. Look at \"An update is in the way\" in guide/problems.md." ;; *) die "rabbitOS is still finishing an update. Look at \"An update is in the way\" in guide/problems.md." ;; esac
  for p in system vendor product; do for s in a b; do [ "$(var is-logical:${p}_$s-cow)" = yes ] && run delete-logical-partition ${p}_$s-cow; done; done
  if ! run -S 100M flash "system_$slot" "$SYS"; then
    tail -12 "$LOG" | grep -qiE 'space|resize' || die "Writing the system failed. Try another cable or USB port, then run this again."
    # The other half's copy of rabbitOS is only there for its updates.
    o=b; [ "$slot" = b ] && o=a; say "  Making room"; for p in system product; do [ "$(var is-logical:${p}_$o)" = yes ] && run delete-logical-partition ${p}_$o; done
    run -S 100M flash "system_$slot" "$SYS" || die "Writing the system failed. Look at guide/problems.md."
  fi
  run reboot; ok
fi

# ---- 5. The apps -----------------------------------------------------------------------------------
step "5 of 5  The first start"
if ! online; then echo "  The first start takes 3 to 6 minutes. A warning that it's unlocked, and then a long wait, is normal."
  echo "  You may see Android's welcome screens. Leave them alone, they go away by themselves."; i=0; while [ $i -lt 1200 ]; do online && break; i=$((i+2)); [ $i = 720 ] && echo "  Still waiting. If the R1 is on and showing Android, unplug it and plug it back in."; sleep 2; done; fi
online || die "The R1 didn't come back. If it's stuck on the unlocked warning, look at \"It won't start\" in guide/problems.md."
i=0; while [ "$("$ADB" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" != 1 ] && [ $i -lt 300 ]; do i=$((i+2)); sleep 2; done; sleep 8
say "  Installing the apps"
for p in os.ac.shell $(cut -d'|' -f1 "$WORK/apps.txt" | grep -v '^os.ac.shell$'); do say "    $p"; "$ADB" install -r -g "$WORK/apps/$p.apk" >> "$LOG" 2>&1 </dev/null || { sleep 5; "$ADB" install -r -g "$WORK/apps/$p.apk" >> "$LOG" 2>&1 </dev/null; } || die "Couldn't install $p."; done
say "  Teaching Jarvis to hear and speak"
D=/sdcard/Android/data/os.ac.shell/files; "$ADB" shell mkdir -p $D/stt $D/voice </dev/null
for f in encoder.onnx decoder.onnx joiner.onnx tokens.txt; do "$ADB" push jarvis/$f $D/stt/ >> "$LOG" 2>&1 || say "${y}    $f didn't copy${n}"; done
if [ -f "$WORK/voice/vocoder.onnx" ]; then for f in "$WORK"/voice/*.onnx jarvis/indexer.bin jarvis/voice_M2.bin jarvis/meta.json; do "$ADB" push "$f" $D/voice/ >> "$LOG" 2>&1 || say "${y}    $(basename "$f") didn't copy${n}"; done; fi
say "  Setting it up"
"$ADB" root >> "$LOG" 2>&1; sleep 3; i=0; while ! online && [ $i -lt 30 ]; do i=$((i+1)); sleep 1; done
"$ADB" push on-r1.sh /data/local/tmp/ >> "$LOG" 2>&1; "$ADB" shell "sh /data/local/tmp/on-r1.sh '$NAME'" </dev/null | tee -a "$LOG" | grep -q ready || die "Setting it up didn't finish. Run this again."
"$ADB" reboot; echo "  One more restart"; sleep 20; i=0; while [ $i -lt 240 ]; do online && [ "$("$ADB" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = 1 ] && break; i=$((i+2)); sleep 2; done; sleep 5
"$ADB" shell "settings put global adb_enabled 0" </dev/null >> "$LOG" 2>&1   # USB commands off again, so a stranger's computer can't use them
echo; echo "${g}${b}That's it. Your R1 has AC OS2.${n}"
echo; echo "You can unplug it. Swipe down from the top for the controls, and join your Wi-Fi in Settings."
echo "Updates come over Wi-Fi from now on: Settings, then Software update."
echo "The \"downloads\" folder next to this isn't needed anymore."
