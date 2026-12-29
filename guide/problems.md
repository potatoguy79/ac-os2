# Fixing problems

Try these first:

- a different USB cable
- a USB port on the computer itself, not a hub
- running the installer again, it continues where it stopped

## It never sees my R1

- The R1 has to be fully off before you plug it in. Hold the side button until the screen goes black.
- Try 4 or 5 times.
- On Windows, reinstall the driver and restart. If Device Manager shows a yellow triangle when you plug in the R1, try another computer.
- Or use Rabbit's site for this part. Keep the installer open, go to the [Flash Tool](https://rabbit-hmi-oss.github.io/flashing/) in Chrome or Edge, click **Enter Fastboot Mode**, plug in the R1 and pick **Preloader**. Close the page once the R1 says FASTBOOT and the installer will continue.

## It says Rabbit hasn't allowed it yet

Start the R1 normally and connect it to Wi-Fi. Turn **bootloader unlock** off and on again on Rabbit's site, wait 10 minutes, restart the R1 and run the installer again.

## Windows stops at 4 of 5

Windows needs one more driver. The installer waits 20 minutes for you.

1. Download [Google's USB driver](https://developer.android.com/studio/run/win-usb) and extract it.
2. Right-click Start and open **Device Manager**.
3. Right-click the device with the yellow triangle (Android or fastboot) and pick **Update driver**.
4. **Browse my computer for drivers**, **Let me pick from a list**, **Have Disk**.
5. Pick **android_winusb.inf** from the folder you extracted, then **Android Bootloader Interface**.

## An update is in the way

If the installer says nothing was written, start the R1 normally, leave it on for 10 minutes, restart it twice and try again.

If it won't start normally, [go back to rabbitOS](go-back.md) first.

## It won't start

Give it 15 minutes. If it's still stuck:

1. Unplug it and hold the side button for 15 seconds.
2. Run the installer again.
3. If that doesn't work, [go back to rabbitOS](go-back.md) and [open an issue](../../../issues) with log.txt from the downloads folder. Mine had rabbitOS 2.3.1 before, other versions might not work.

## Google says my device isn't certified

1. Copy the long ID number from the message on the R1. If you're still in the setup, **Register this R1** does this for you.
2. Enter it at [google.com/android/uncertified](https://www.google.com/android/uncertified) with the same Google account.
3. Restart the R1. It can take a few hours.

## Jarvis sounds like a robot

His voice didn't download. Turn on **USB debugging** in Settings, Device testing, plug in the R1 and run the installer again.

## Something else

[Open an issue](../../../issues). Say what computer you have and what step it stopped on, and attach log.txt from the downloads folder. The log can have your first name in it if you typed one.
