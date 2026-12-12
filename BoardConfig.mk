#
# Copyright (C) 2017-2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from common msm8953-common
include device/lenovo/msm8953-common/BoardConfigCommon.mk

DEVICE_PATH := device/lenovo/TB8703N

# Asserts
TARGET_OTA_ASSERT_DEVICE := TB-8703X,TB-8703F,TB-8703R,TB-8703N,TB8703X,TB8703F,TB8703N,TB8703R

# TB8703N builds the mainline kernel, appended DTB and M248 boot payload together.
TARGET_KERNEL_SOURCE := TB8703/linux-msm8953-mainline
TARGET_KERNEL_VERSION := 6.12
TARGET_KERNEL_CONFIG_EXT := $(TARGET_KERNEL_SOURCE)/m0-initramfs/tb8703n.config
TARGET_NO_KERNEL_OVERRIDE := true
BOARD_CUSTOM_BOOTIMG_MK := $(DEVICE_PATH)/mainline/boot.mk

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Inherit the proprietary files
include vendor/lenovo/TB8703N/BoardConfigVendor.mk
