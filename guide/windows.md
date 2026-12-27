# Installing from Windows

This works on Windows 10 and 11. Do the steps in order, and don't skip the driver.

## 1. Ask Rabbit to unlock it

Rabbit has a switch for this on their website. Without it the R1 won't accept anything new.

1. Turn the R1 on and connect it to Wi-Fi. If it wants to update, let it finish, then restart it once.
2. On your computer, open [Rabbit's page about developer mode](https://www.rabbit.tech/support/article/unlock-bootloader-rabbit-r1) and log in to your Rabbit account from there.
3. Go to **settings**, then **r1**, and turn on **developer mode**.
4. It asks you to type a sentence that says you know the warranty is over, and your R1's IMEI (a long number, it's on the R1 in its device info). Do that and confirm.
5. In the same place, turn on **bootloader unlock**.
6. Leave the R1 on and on Wi-Fi for about five minutes so it hears about it.

Rabbit changes their website now and then. If the buttons have other names, look for anything with "developer" or "unlock" in it.

## 2. Install the USB driver

Windows doesn't know what an R1 is until you do this.

1. Open [Rabbit's download page](https://github.com/rabbit-hmi-oss/firmware/releases) and look for **MediaTek USB driver**. Download it.
2. Right-click the ZIP and choose **Extract All**.
3. Open the new folder and run the installer in it. Say yes when Windows asks.
4. Restart your computer.

## 3. Download AC OS2

1. **[Click here to download it](https://github.com/potatoguy79/ac-os2/archive/refs/heads/main.zip)** (about 130 MB).
2. Open your Downloads folder, right-click **ac-os2-main** and choose **Extract All**, then **Extract**.

Don't skip the extracting. It won't work from inside the ZIP.

## 4. Run it

1. Open the folder you just extracted, and the **ac-os2-main** folder inside it.
2. Double-click **install-windows**.
3. If a blue box says "Windows protected your PC", click **More info**, then **Run anyway**. Windows says that about anything it hasn't seen many people download.
4. A window with text opens. Read what it says, type `yes` and press Enter.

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
