#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/ayn/odin2thor

# Google apps (MindTheGapps in vendor/gapps) are built in when synced, so the
# product partition needs no free space reserved for flashing them later.
ifneq ($(wildcard vendor/gapps/arm64/arm64-vendor.mk),)
WITH_GMS := true
endif

# Include the common OEM chipset BoardConfig.
include device/ayn/qcs8550-common/BoardConfigCommon.mk

# Display
TARGET_SCREEN_DENSITY := 360

# DTBO
# The Thor GPT has 24 MiB dtbo_a/dtbo_b partitions.
BOARD_DTBOIMG_PARTITION_SIZE := 25165824
TARGET_MERGE_DTBOS_WILDCARD := *ayn-odin2-thor*

# Power
# Double tap to wake on both screens: their FocalTech panels stay in gesture mode while the screen
# is off and send KEY_WAKEUP on a double tap. The power HAL writes every node in this list.
SOONG_CONFIG_NAMESPACES += qtipower
SOONG_CONFIG_qtipower += tap_to_wake_node
SOONG_CONFIG_qtipower_tap_to_wake_node := /sys/devices/platform/soc/ac0000.qcom,qupv3_1_geni_se/a90000.i2c/i2c-3/3-0038/fts_gesture_mode /sys/devices/platform/soc/9c0000.qcom,qupv3_i2c_geni_se/98c000.i2c/i2c-1/1-0038/fts_gesture_mode

# Properties
DEVICE_PROPERTIES_PATH := $(DEVICE_PATH)/properties
TARGET_VENDOR_PROP += $(DEVICE_PROPERTIES_PATH)/vendor.prop

# Recovery
TARGET_RECOVERY_DEFAULT_ROTATION := ROTATION_RIGHT
TARGET_RECOVERY_DEFAULT_TOUCH_ROTATION := ROTATION_RIGHT

# Include the proprietary files BoardConfig.
include vendor/ayn/odin2thor/BoardConfigVendor.mk
