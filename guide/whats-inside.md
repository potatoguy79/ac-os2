# What's inside

You don't need any of this to install it. It's here for people who like to know.

## What it does to your R1

1. Downloads LineageOS 21 (Android 14), the build `lineage-21.0-20250621-UNOFFICIAL-arm64_bgN-signed` by Andy Yan.
2. Puts AC OS2's system together on your own computer, from that file plus `files/system.data.gz`. `files/system.map` says which piece goes where. That way nobody else's software has to be handed out from here, and the result has to match one exact fingerprint before it's used.
3. Gets the R1 into fastboot. It has no volume buttons, so the installer answers it over USB in the second after it gets power.
4. Unlocks it, if it isn't unlocked yet.
5. Writes `vbmeta` (so it may start a system that isn't Rabbit's) and `system`, and wipes your data.
6. Installs the newest AC OS2 apps and gives them the permissions they need. The whole list is in `files/on-r1.sh`.
7. Turns USB debugging back off.

It never writes to the preloader, lk, boot, vendor, the modem, or any of the partitions with your serial number and calibration (nvram, nvdata, proinfo, protect, seccfg). If there's no room for the system, it removes the spare copy of rabbitOS that only its updates use.

## Good to know

- The apps come from [acos2-updates](https://github.com/potatoguy79/acos2-updates). The R1 looks there for updates too.
- This Android is a developer build, so while USB debugging is on, any computer you plug the R1 into can use it without asking. That's why the installer turns it off. Leave it off unless you need it.
- An unlocked R1 that gets stolen is easier to get into than a locked one.

## Thanks to

- [LineageOS](https://lineageos.org), [Andy Yan](https://sourceforge.net/projects/andyyan-gsi/) and TrebleDroid, for the Android underneath
- [r1_escape](https://github.com/RabbitHoleEscapeR1/r1_escape), who worked out how to get into an R1 first. The `vbmeta.img` here is theirs.
- [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) and its speech model, for Jarvis's hearing ([license](../files/jarvis/LICENSE-hearing.txt))
- [Supertonic 3](https://huggingface.co/Supertone/supertonic-3) by Supertone Inc., for Jarvis's voice. It has [rules about what you may use it for](../files/jarvis/LICENSE-voice.txt) (section "Attachment A"), and they count for you too. `voice_M2.bin`, `indexer.bin` and `meta.json` are its settings files, repacked so the R1 can read them faster.
- [Inter](https://rsms.me/inter/), the typeface, by Rasmus Andersson
- [Open-Meteo](https://open-meteo.com), for the weather

Rabbit and R1 are names that belong to Rabbit Inc. This isn't theirs and they have nothing to do with it.
