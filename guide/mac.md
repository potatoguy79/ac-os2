# Mac

## 1. Get your R1 unlocked

1. Turn on your R1, connect it to Wi-Fi and let it finish any updates. Restart it once.
2. Go to [Rabbit's developer mode page](https://www.rabbit.tech/support/article/unlock-bootloader-rabbit-r1) and log in to your Rabbit account from there.
3. Open **settings**, then **r1**, and turn on **developer mode**. You have to type a sentence about the warranty and your IMEI, which is in the R1's device info.
4. Turn on **bootloader unlock** in the same spot.
5. Leave the R1 on Wi-Fi for 5 minutes.

## 2. Download AC OS2

1. **[Download AC OS2](https://github.com/potatoguy79/ac-os2/archive/refs/heads/main.zip)** (110 MB)
2. If it's still a ZIP in your Downloads, double-click it.

## 3. Run it

1. Press Command + Space, type `terminal` and press Return.
2. Type `bash` and a space.
3. Drag **install-mac.command** from the ac-os2-main folder into the Terminal window and press Return.
4. Allow access to your Downloads folder if it asks.
5. Type `yes` and press Return.

Click **Allow** if your Mac asks about connecting an accessory.

## 4. Follow the window

It counts up to 5.

1. **Downloading**, 10 to 30 minutes.
2. **Connecting.** Turn off the R1 (hold the side button), unplug it, press Return, then plug it back in. It should say FASTBOOT. If nothing happens after 30 seconds, unplug it, turn it off and try again. This can take a few tries.
3. **Unlocking.** If the R1 asks something, press the side button.
4. **Installing**, about 10 minutes. Don't unplug it.
5. **First start**, about 10 minutes. It shows an unlocked warning first, that's normal.

Unplug it when it says **That's it. Your R1 has AC OS2.**

## 5. Set up your R1

It takes you through it on its own screen, in two parts.

1. **Android's part.** Connect to Wi-Fi, then sign in to Google if you want apps from the Play Store. After you sign in there's a third step, **Register this R1**. It copies a number and opens Google's page, where you paste it. Google Play may refuse to open until you do, and it can take a few hours to notice.
2. **AC OS2's part.** Your name, a look, and a check of the screen, wheel, speaker, microphone, camera and the rest. If something's wrong it tells you what to do.

You can run the check again from Settings, **System**, **Device testing**, **System check**.

Swipe up for home, in from the side for back, and down from the top for controls.

Something not working? [Fixing problems](problems.md)
