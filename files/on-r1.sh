# Runs on the R1, after its first start. Makes AC OS2 the home screen, lock screen and keyboard, and gives its apps
# the permissions they need, so you don't have to say yes to thirty questions.
q() { "$@" >/dev/null 2>&1 || true; }
q settings put global device_provisioned 1
q settings put secure user_setup_complete 1
# Android's welcome screens are made for big phones and don't fit.
for c in com.google.android.setupwizard/com.google.android.setupwizard.SetupWizardActivity com.google.android.setupwizard/com.google.android.setupwizard.predeferred.PreDeferredLifecycleScheduler org.lineageos.setupwizard/org.lineageos.setupwizard.SetupWizardActivity org.lineageos.setupwizard/org.lineageos.setupwizard.DeviceSpecificActivity; do q pm disable $c; done
for p in com.google.android.setupwizard org.lineageos.setupwizard; do q pm disable-user --user 0 $p; done   # the line above only works with root
q am force-stop com.google.android.setupwizard; q am force-stop org.lineageos.setupwizard
q wm density 210
q cmd role add-role-holder android.app.role.HOME os.ac.shell
q cmd role add-role-holder android.app.role.BROWSER os.ac.browser
q cmd notification allow_listener os.ac.shell/os.ac.shell.system.AcNotificationListener
q cmd notification allow_dnd os.ac.shell
for o in SYSTEM_ALERT_WINDOW WRITE_SETTINGS GET_USAGE_STATS MANAGE_EXTERNAL_STORAGE PROJECT_MEDIA USE_FULL_SCREEN_INTENT ACCESS_RESTRICTED_SETTINGS; do q appops set os.ac.shell $o allow; done
for o in WRITE_SETTINGS GET_USAGE_STATS REQUEST_INSTALL_PACKAGES ACCESS_RESTRICTED_SETTINGS; do q appops set os.ac.settings $o allow; done
q appops set os.ac.store REQUEST_INSTALL_PACKAGES allow; q appops set os.ac.apps MANAGE_EXTERNAL_STORAGE allow; q appops set os.ac.camera MANAGE_MEDIA allow
for p in POST_NOTIFICATIONS ACCESS_FINE_LOCATION ACCESS_COARSE_LOCATION NEARBY_WIFI_DEVICES BLUETOOTH_CONNECT BLUETOOTH_ADVERTISE RECORD_AUDIO; do q pm grant os.ac.shell android.permission.$p; done
for p in WRITE_SECURE_SETTINGS ACCESS_FINE_LOCATION ACCESS_COARSE_LOCATION BLUETOOTH_CONNECT BLUETOOTH_SCAN READ_LOGS DUMP RECORD_AUDIO PACKAGE_USAGE_STATS POST_NOTIFICATIONS; do q pm grant os.ac.settings android.permission.$p; done
for p in CAMERA NEARBY_WIFI_DEVICES READ_MEDIA_IMAGES READ_MEDIA_VIDEO RECORD_AUDIO; do q pm grant os.ac.camera android.permission.$p; done
for p in POST_NOTIFICATIONS RECORD_AUDIO READ_MEDIA_AUDIO; do q pm grant os.ac.apps android.permission.$p; done
q pm grant os.ac.browser android.permission.POST_NOTIFICATIONS; q pm grant os.ac.store android.permission.POST_NOTIFICATIONS
q settings put secure enabled_accessibility_services os.ac.shell/os.ac.shell.system.AcInputService
q settings put secure accessibility_enabled 1
q ime enable os.ac.shell/.keyboard.AcKeyboardService; q ime set os.ac.shell/.keyboard.AcKeyboardService; q ime disable com.android.inputmethod.latin/.LatinIME
q ime disable com.google.android.tts/com.google.android.apps.speech.tts.googletts.settings.asr.voiceime.VoiceInputMethodService
# AC OS2 has its own lock screen, always-on display and charging screen.
q locksettings set-disabled true
q settings put secure lock_screen_lock_after_timeout 2147483647
q settings put secure screensaver_components os.ac.shell/os.ac.shell.standby.ChargingDream
q settings put secure screensaver_enabled 1; q settings put secure screensaver_activate_on_sleep 1; q settings put secure screensaver_activate_on_dock 1
for k in doze_enabled doze_always_on doze_pick_up_gesture doze_tap_gesture doze_double_tap_gesture doze_pulse_on_pick_up doze_wake_screen_gesture doze_wake_display_gesture doze_quick_pickup_gesture; do q settings put secure $k 0; done
q cmd overlay enable-exclusive --category com.android.internal.systemui.navbar.gestural
q settings put secure immersive_mode_confirmations confirmed
q device_config put systemui clipboard_overlay_enabled false
q dumpsys deviceidle whitelist +os.ac.shell   # so a call from far away is answered while it sleeps
for f in ignore_incompleted_ipv6_dns_server ignore_incompleted_ipv6_default_router mcast_resolicit router_mac_change_failure_only_after_roam; do q device_config put connectivity ip_reachability_${f}_version 1; done   # stay on Wi-Fi when the router goes quiet for a moment
q settings put global heads_up_notifications_enabled 0
q cmd uimode night yes
settings put secure theme_customization_overlay_packages '{"android.theme.customization.system_palette":"4CD6B4","android.theme.customization.accent_color":"4CD6B4","android.theme.customization.color_source":"preset"}' >/dev/null 2>&1
for o in $(cmd overlay list 2>/dev/null | grep -i lato | grep -o '[A-Za-z0-9_.]*lato[A-Za-z0-9_.]*'); do q cmd overlay enable-exclusive --category $o; done
q settings put system lockscreen_sounds_enabled 0; q settings put system sound_effects_enabled 0
q settings put global charging_sounds_enabled 0; q settings put global charging_vibration_enabled 0; q settings put secure charging_sounds_enabled 0; q settings put secure charging_vibration_enabled 0
q settings put system screen_off_timeout 60000
F=/sdcard/Android/data/os.ac.shell/files; chmod 2775 $F/stt $F/voice2 >/dev/null 2>&1; chmod 644 $F/stt/* $F/voice2/* >/dev/null 2>&1
# AC OS2's own first-time setup, which ends with a check of the whole R1.
q settings put global acos_setup 1
q input keyevent KEYCODE_WAKEUP; q input keyevent KEYCODE_HOME
echo ready
