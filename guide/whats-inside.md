# What the installer does

1. Downloads LineageOS 21 (`lineage-21.0-20250621-UNOFFICIAL-arm64_bgN-signed` by Andy Yan)
2. Builds the AC OS2 system on your computer from that and `files/system.data.gz`, then checks the SHA-256. It also changes two things that made LineageOS slow to start on the R1: a search for an Oppo phone's name (`rw-system.sh`), and Rabbit's USB control for its AI (`ro.vendor.cua.enable=0`)
3. Puts the R1 in fastboot through the MediaTek preloader
4. Unlocks the bootloader
5. Flashes `vbmeta` and `system` and wipes user data
6. Installs the apps from [acos2-updates](https://github.com/potatoguy79/acos2-updates) and sets permissions (`files/on-r1.sh`)
7. Turns on the first-time setup and turns off USB debugging

It doesn't write to preloader, lk, boot, vendor, the modem, nvram, nvdata, proinfo, protect or seccfg. If there's no room for the system, it deletes the inactive slot's copy of rabbitOS.

Keep USB debugging off when you're not using it. This Android build doesn't ask before letting a computer in.

## Credits

- [LineageOS](https://lineageos.org), [Andy Yan](https://sourceforge.net/projects/andyyan-gsi/) and TrebleDroid
- [r1_escape](https://github.com/RabbitHoleEscapeR1/r1_escape) for the fastboot method and `vbmeta.img`
- [sherpa-onnx](https://github.com/k2-fsa/sherpa-onnx) for speech recognition ([license](../files/jarvis/LICENSE-hearing.txt))
- [Parakeet TDT-CTC 110M](https://huggingface.co/nvidia/parakeet-tdt_ctc-110m-en) by NVIDIA for understanding what you said (CC BY 4.0), in [this 8-bit version](https://huggingface.co/punitd/sherpa-onnx-nemo-parakeet_tdt_transducer_110m-en-36000-int8). The R1 downloads it over Wi-Fi, 130 MB, the first time
- [Supertonic 2](https://huggingface.co/Supertone/supertonic-2) by Supertone Inc. for Jarvis's voice ([license](../files/jarvis/LICENSE-voice.txt), the use restrictions in Attachment A apply to you too). `voice_M2.bin`, `indexer.bin` and `meta.json` are repacked from it, and `est_q8.onnx` is its `vector_estimator.onnx` made smaller (8-bit).
- [LFM2.5 1.2B](https://huggingface.co/LiquidAI/LFM2.5-1.2B-Instruct) by Liquid AI for answers with no internet (LFM Open License), in [this 4-bit version](https://huggingface.co/litert-community/LFM2.5-1.2B-Instruct). Optional, 736 MB: open Offline brain on the R1 to get it
- [Inter](https://rsms.me/inter/) by Rasmus Andersson
- [Open-Meteo](https://open-meteo.com) for weather

Rabbit and R1 are trademarks of Rabbit Inc.
