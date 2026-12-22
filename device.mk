#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Charger
PRODUCT_PACKAGES += \
    charger_rgb

# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display/display_settings.xml:$(TARGET_COPY_OUT_VENDOR)/etc/display_settings.xml \
    $(LOCAL_PATH)/configs/display/device_state_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/devicestate/device_state_configuration.xml \
    $(LOCAL_PATH)/configs/display/display_id_4630946441858561667.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630946441858561667.xml \
    $(LOCAL_PATH)/configs/display/display_id_4630946482288158084.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630946482288158084.xml \
    $(LOCAL_PATH)/configs/display/display_layout_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_layout_configuration.xml

# Gamepad MCU firmware: the thor-gamepad driver keeps the MCU on this image.
PRODUCT_COPY_FILES += \
    hardware/ayn/firmware/thor-gamepad-mcu.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/thor-gamepad-mcu.bin

# IDC
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/idc/fts_ts.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/fts_ts.idc \
    $(LOCAL_PATH)/configs/idc/fts_ts_secondary.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/fts_ts_secondary.idc \
    $(LOCAL_PATH)/configs/idc/gpio-keys.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/gpio-keys.idc \
    $(LOCAL_PATH)/configs/idc/kalama-qrd-snd-card_Button_Jack.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/kalama-qrd-snd-card_Button_Jack.idc \
    $(LOCAL_PATH)/configs/idc/kalama-qrd-snd-card_Headset_Jack.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/kalama-qrd-snd-card_Headset_Jack.idc \
    $(LOCAL_PATH)/configs/idc/pmic_pwrkey.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/pmic_pwrkey.idc \
    $(LOCAL_PATH)/configs/idc/pmic_resin.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/pmic_resin.idc

# Keylayout
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/keylayout/gpio-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys.kl

# Overlay
PRODUCT_PACKAGES += \
    Frameworks-Thor-Overlay \
    Settings-Thor-Overlay \
    LineageSDK-Thor-Overlay \
    SystemUI-Thor-Overlay \
    Updater-Thor-Overlay

$(call inherit-product, hardware/ayn/overlay/dualscreen/dualscreen.mk)

# Recovery
PRODUCT_PACKAGES += \
    recovery_rgb

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Updater: ThorOS builds are hosted on its own server, not on download.lineageos.org.
PRODUCT_SYSTEM_EXT_PROPERTIES += \
    lineage.updater.uri=https://dl.ilovekt.com/thoros/updater/odin2thor.json

# Inherit from the common OEM chipset makefile.
$(call inherit-product, device/ayn/qcs8550-common/common.mk)

# Inherit from the proprietary files makefile.
$(call inherit-product, vendor/ayn/odin2thor/odin2thor-vendor.mk)
