# AC OS2 for the Rabbit R1

![The home screen with a song playing, the weather, and the controls](pictures/screens.png)

*Screenshots from a real R1. The song is Be Sincere by Neb.*

This turns your Rabbit R1 into a small Android device with its own look. You get real apps (Spotify, YouTube, anything from the Play Store), a lock screen that shows your music and its lyrics, a voice assistant called Jarvis, a camera, weather, and a remote so you can use the R1 from your computer or phone. After that, updates come over Wi-Fi, straight from the R1's own settings.

The home screen takes its colors from whatever you're listening to. The weather is a picture of the sky outside, and you can drag along the hills to see any hour of the day:

![Seattle now, Seattle at 1 in the morning, and the week](pictures/weather.png)

It's free. You don't need to know anything about programming.

## Start here

Pick the computer you're going to use. Each guide goes one step at a time.

- **[I have Windows](guide/windows.md)**
- **[I have a Mac](guide/mac.md)**
- **[I have Linux](guide/linux.md)**

You'll need:

- a Rabbit R1 with at least half its battery
- a USB-C cable that carries data (some cheap ones only charge)
- 10 GB of free space on the computer
- about 45 minutes, most of it waiting

## Read this first

- **Everything on the R1 gets deleted.** Copy off anything you want to keep.
- **Your warranty ends.** Rabbit says so when you ask them to unlock it, and they mean it.
- **rabbitOS goes away.** You can put it back later with Rabbit's own tool. [Here's how](guide/go-back.md).
- **This installer is new.** AC OS2 runs every day on the R1 it was made on. That one was set up by hand, with nearly the same steps. The installer that does it all for you has been tested on computers and against a pretend R1, but not on a real one from start to finish yet. If you're one of the first and something goes wrong, [open an issue](../../issues) and paste what it said.
- Some banking apps won't run on an unlocked device. That's true for every unlocked Android device, not just this one.

Rabbit doesn't make this and won't help you with it, so please don't write to them about it.

## Questions

**How do I get updates?**
On the R1: Settings, then Software update. It downloads and installs by itself.

**Something went wrong.**
Have a look at [Fixing problems](guide/problems.md). Running the installer a second time is always fine, it picks up where it stopped.

**Can this ruin my R1 for good?**
The installer never touches the parts that make your R1 yours (its serial number, its radio settings) or the part that starts it up. So even if it stops halfway, you can plug it in and try again, or put rabbitOS back. Nobody can promise you there's zero risk, though.

**What does it download, and from where?**
Android itself from the person who builds it (Andy Yan, on SourceForge), Google's USB tool from Google, Jarvis's voice from the company that made it (on Hugging Face), and AC OS2 from GitHub. Every one of those except Google's tool is checked against a fingerprint before it's used. More about that in [What's inside](guide/whats-inside.md).

Made by Andres Campos.
