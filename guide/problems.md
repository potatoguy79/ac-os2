# Fixing problems

First, try the easy things. They fix most of it:

- Use another USB cable. Plenty of cables only charge.
- Plug it straight into the computer, not into a hub or a screen.
- Run the installer again. It's safe, and it carries on from where it stopped.

## It never sees my R1

It keeps saying it's waiting, and the R1 just charges or starts normally.

- The R1 has to be really off before you plug it in. Hold the side button until the screen goes black, unplug it, count to five, and plug it in.
- Try it four or five times. The R1 only listens for about a second.
- **On Windows**, do the driver step again and restart the computer. Then open Device Manager (right-click the Start button) and watch it while you plug the R1 in. Something with "MediaTek" or "Preloader" should show up for a moment. If it has a yellow triangle, Windows is blocking the driver. The easiest way around that is to use another computer, or a Mac.
- You can also let Rabbit's website do this part. Leave the installer open, open [Rabbit's Flash Tool](https://rabbit-hmi-oss.github.io/flashing/) in Chrome or Edge, and do only this: click **Enter Fastboot Mode**, plug the R1 in, and quickly pick the one with **Preloader** in its name. Once the R1 says FASTBOOT, close that page. The installer notices by itself.

## It says Rabbit hasn't allowed it yet

The switch on Rabbit's website hasn't reached your R1. Unplug it, start it normally, and check that it's on Wi-Fi. Turn **bootloader unlock** off and on again on the website, wait ten minutes, and restart the R1. Then run the installer again.

## Windows stops at 4 of 5

Halfway through, the R1 turns into a different kind of USB device, and some Windows computers don't know that one. You have 20 minutes, so take your time:

1. Download [Google's USB driver](https://developer.android.com/studio/run/win-usb) and extract the ZIP.
2. Right-click the Start button and open **Device Manager**.
3. Find the one with a yellow triangle. It's usually called **Android** or **fastboot**.
4. Right-click it, then **Update driver**, then **Browse my computer for drivers**, then **Let me pick from a list**, then **Have Disk**.
5. Go to the folder from step 1, pick **android_winusb.inf**, and choose **Android Bootloader Interface**. Say yes to the warning.

The installer notices and goes on.

## An update is in the way

rabbitOS downloaded an update and isn't done with it.

If the installer said nothing was written, start the R1 normally, leave it on for ten minutes, and restart it twice. Then try again. If it doesn't start normally anymore, [put rabbitOS back](go-back.md) first, and then run the installer.

## It won't start

A warning that the device is unlocked is normal. It goes away after a few seconds, and then the first start takes a few minutes. If it's still on the same screen after 15 minutes:

1. Unplug it and hold the side button for 15 seconds until it's off.
2. Run the installer again and let it do everything once more.
3. Still stuck? Your R1 may have a version of rabbitOS that this hasn't been tried with. It's known to work on an R1 that had rabbitOS 2.3.1. [Put rabbitOS back](go-back.md), then [open an issue](../../../issues) with the file **log.txt** from the **downloads** folder, so it can get fixed.

## Google says my device isn't certified

That happens on every device with a home-made Android. Google has a form for it:

1. On the R1, open the Play Store or browser and look for the message. It may show a long number, the "Google Services Framework ID".
2. Open [google.com/android/uncertified](https://www.google.com/android/uncertified) signed in with the same Google account, type that number in, and submit it.
3. Restart the R1 and wait. It can take a few hours.

## Jarvis has a robot voice

Its real voice didn't download. On the R1, open Settings, then Device testing, and turn on **USB debugging** at the bottom. Then plug the R1 in and run the installer again. It skips straight to the apps and the voice.

## Asking for help

[Open an issue](../../../issues) and say which computer you have and which step it stopped at. Attach **log.txt** from the **downloads** folder. It has the technical stuff but no passwords. It does have the first name you typed, if you want to take that out.
