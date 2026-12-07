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

PRODUCT_NAME := lineage_odin2thor
PRODUCT_DEVICE := odin2thor
PRODUCT_MANUFACTURER := AYN
PRODUCT_BRAND := AYN
PRODUCT_MODEL := Thor

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceProduct=odin2thor
