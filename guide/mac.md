# Installing from a Mac

Any Mac from the last ten years or so is fine. There's nothing to install first.

## 1. Ask Rabbit to unlock it

Rabbit has a switch for this on their website. Without it the R1 won't accept anything new.

1. Turn the R1 on and connect it to Wi-Fi. If it wants to update, let it finish, then restart it once.
2. On your computer, open [Rabbit's page about developer mode](https://www.rabbit.tech/support/article/unlock-bootloader-rabbit-r1) and log in to your Rabbit account from there.
3. Go to **settings**, then **r1**, and turn on **developer mode**.
4. It asks you to type a sentence that says you know the warranty is over, and your R1's IMEI (a long number, it's on the R1 in its device info). Do that and confirm.
5. In the same place, turn on **bootloader unlock**.
6. Leave the R1 on and on Wi-Fi for about five minutes so it hears about it.

Rabbit changes their website now and then. If the buttons have other names, look for anything with "developer" or "unlock" in it.

## 2. Download AC OS2

1. **[Click here to download it](https://github.com/potatoguy79/ac-os2/archive/refs/heads/main.zip)** (about 130 MB).
2. Open your Downloads folder. If you see **ac-os2-main.zip**, double-click it. You'll get a folder called **ac-os2-main**.

## 3. Run it

If you double-click the file, your Mac will probably refuse to open it, because it isn't from the App Store. This way always works:

1. Press Command and the space bar together, type `terminal` and press Return. A window with text opens.
2. Type `bash` and then a space. Don't press Return yet.
3. Open the **ac-os2-main** folder and drag the file **install-mac.command** into that window. A long line of text shows up after the word bash. That's right.
4. Now press Return.
5. If your Mac asks whether Terminal may use your Downloads folder, say yes.
6. Read what it says, type `yes` and press Return.

If your Mac asks to let an accessory connect when you plug the R1 in, click **Allow**.

## What you'll see

The window counts from 1 to 5.

| | What's happening | How long |
|---|---|---|
| 1 | Downloading. Go do something else. | 10 to 30 minutes |
| 2 | It asks you to turn the R1 off, unplug it, and plug it back in. The R1 then says FASTBOOT in small letters. | 1 minute |
| 3 | Unlocking. If the R1 asks something, press its side button for yes. | 1 minute |
| 4 | Installing. **Don't touch the cable.** | 10 minutes |
| 5 | The first start. The R1 shows a warning that it's unlocked, and then it takes a while. | 10 minutes |

To turn the R1 off: hold the side button and choose power off. If it won't, keep holding for 10 to 15 seconds until the screen goes black.

Step 2 can take a couple of tries. The R1 only listens for about a second after you plug it in. If nothing happens in half a minute, unplug it, make sure it's off, and plug it in again.

When it says **That's it. Your R1 has AC OS2**, unplug it.

## The first five minutes on your R1

- Swipe up to go home. Swipe in from the left or right edge to go back. Swipe down from the top for the controls.
- The wheel scrolls and changes the volume. Everything works by touch too.
- Open **Settings** and join your Wi-Fi.
- Open the Play Store and sign in with Google to get your apps.
- Go to Settings, then **Software update**, to see if there's anything newer.
- Say "Hey Jarvis" and ask it something.

If it says the device isn't certified by Google when you sign in, see [Fixing problems](problems.md#google-says-my-device-isnt-certified).
