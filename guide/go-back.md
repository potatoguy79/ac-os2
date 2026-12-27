# Putting rabbitOS back

You can do this whenever you like, with Rabbit's own tool. It deletes everything on the R1 again. It doesn't bring the warranty back.

You need Chrome or Edge. Safari and Firefox can't talk to USB devices.

1. Open [Rabbit's download page](https://github.com/rabbit-hmi-oss/firmware/releases) and download the newest rabbitOS ZIP. Unzip it and remember where the folder is.
2. On Windows, install the MediaTek USB driver from that same page if you haven't yet.
3. Turn the R1 off and unplug it.
4. Open [Rabbit's Flash Tool](https://rabbit-hmi-oss.github.io/flashing/) and click **Enter Fastboot Mode**.
5. Plug the R1 in. A small window pops up. Quickly pick the one with **Preloader** in its name and click the button. You get about a second and a half, so it may take a few tries.
6. When the R1 says FASTBOOT, click **Select Device in Fastboot** and pick it.
7. Click **Flash Stock ROM** and choose the folder from step 1. Wait until it's finished.

Then the R1 starts up like it did on the first day, and rabbitOS updates itself over Wi-Fi.
