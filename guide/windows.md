# Windows

Windows 10 or 11.

## 1. Get your R1 unlocked

1. Turn on your R1, connect it to Wi-Fi and let it finish any updates. Restart it once.
2. Go to [Rabbit's developer mode page](https://www.rabbit.tech/support/article/unlock-bootloader-rabbit-r1) and log in to your Rabbit account from there.
3. Open **settings**, then **r1**, and turn on **developer mode**. You have to type a sentence about the warranty and your IMEI, which is in the R1's device info.
4. Turn on **bootloader unlock** in the same spot.
5. Leave the R1 on Wi-Fi for 5 minutes.

## 2. Install the USB driver

1. Download the **MediaTek USB driver** from [Rabbit's firmware page](https://github.com/rabbit-hmi-oss/firmware/releases).
2. Right-click the ZIP and pick **Extract All**.
3. Run the installer inside.
4. Restart your computer.

## 3. Download AC OS2

1. **[Download AC OS2](https://github.com/potatoguy79/ac-os2/archive/refs/heads/main.zip)** (110 MB)
2. Right-click **ac-os2-main** in your Downloads and pick **Extract All**. It won't run from inside the ZIP.

## 4. Run it

1. Open the extracted folder and double-click **install-windows**.
2. If you get "Windows protected your PC", click **More info**, then **Run anyway**.
3. Type `yes` and press Enter.

## 5. Follow the window

It counts up to 5.

1. **Downloading**, 10 to 30 minutes.
2. **Connecting.** Turn off the R1 (hold the side button), unplug it, press Enter, then plug it back in. It should say FASTBOOT. If nothing happens after 30 seconds, unplug it, turn it off and try again. This can take a few tries.
3. **Unlocking.** If the R1 asks something, press the side button.
4. **Installing**, about 10 minutes. Don't unplug it.
5. **First start**, about 10 minutes. It shows an unlocked warning first, that's normal.

Unplug it when it says **That's it. Your R1 has AC OS2.**

## 6. Set up your R1

- Connect to Wi-Fi in Settings
- Sign in to the Play Store to get your apps
- Check Settings, then Software update

Swipe up for home, in from the side for back, and down from the top for controls.

Something not working? [Fixing problems](problems.md)
