# What the installer does

1. Downloads LineageOS 21 (`lineage-21.0-20250621-UNOFFICIAL-arm64_bgN-signed` by Andy Yan)
2. Builds the AC OS2 system on your computer from that and `files/system.data.gz`, then checks the SHA-256
3. Puts the R1 in fastboot through the MediaTek preloader
4. Unlocks the bootloader
5. Flashes `vbmeta` and `system` and wipes user data
6. Installs the apps from [acos2-updates](https://github.com/potatoguy79/acos2-updates) and sets permissions (`files/on-r1.sh`)
7. Turns off USB debugging

It doesn't write to preloader, lk, boot, vendor, the modem, nvram, nvdata, proinfo, protect or seccfg. If there's no room for the system, it deletes the inactive slot's copy of rabbitOS.

Keep USB debugging off when you're not using it. This Android build doesn't ask before letting a computer in.

## Credits

- [LineageOS](https://lineageos.org), [Andy Yan](https://sourceforge.net/projects/andyyan-gsi/) and TrebleDroid
- [r1_escape](https://github.com/RabbitHoleEscapeR1/r1_escape) for the fastboot method and `vbmeta.img`
- [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) for speech recognition ([license](../files/jarvis/LICENSE-hearing.txt))
- [Supertonic 3](https://huggingface.co/Supertone/supertonic-3) by Supertone Inc. for Jarvis's voice ([license](../files/jarvis/LICENSE-voice.txt), the use restrictions in Attachment A apply to you too). `voice_M2.bin`, `indexer.bin` and `meta.json` are repacked from it.
- [Inter](https://rsms.me/inter/) by Rasmus Andersson
- [Open-Meteo](https://open-meteo.com) for weather

Rabbit and R1 are trademarks of Rabbit Inc.
