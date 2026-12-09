#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from odin2thor device
$(call inherit-product, device/ayn/odin2thor/device.mk)

# ThorOS: name the build after the project, keeping LineageOS's versioning.
# Must be set before vendor/lineage/config/version.mk is read.
TARGET_UNOFFICIAL_BUILD_ID := ThorOS

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

# Google apps (MindTheGapps), when vendor/gapps is synced.
$(call inherit-product-if-exists, vendor/gapps/arm64/arm64-vendor.mk)

PRODUCT_NAME := lineage_odin2thor
PRODUCT_DEVICE := odin2thor
PRODUCT_MANUFACTURER := AYN
PRODUCT_BRAND := AYN
PRODUCT_MODEL := Thor

# The stock firmware (Thor_V1.0.0.377_20260206) sets no ro.build.fingerprint;
# init derives this one from its odm identity and build ids.
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildFingerprint=qti/kalama/kalama:13/TKQ1.231222.001/eng.Thor.20260206.163241:user/release-keys \
    DeviceProduct=odin2thor
