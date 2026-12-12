#
# Copyright (C) 2017-2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from msm8953-common
$(call inherit-product, device/lenovo/msm8953-common/msm8953.mk)

# Get tablet dalvik parameters
$(call inherit-product,frameworks/native/build/tablet-10in-xhdpi-2048-dalvik-heap.mk)

# Overlay
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Boot animation
TARGET_SCREEN_HEIGHT := 1920
TARGET_SCREEN_WIDTH := 1200

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Camera
PRODUCT_PACKAGES += \
    camera.msm8953 

# Camera shim
PRODUCT_PACKAGES += \
    libshims_camera

# The TB8703N bootloader reports androidboot.baseband=msm.  Keep the GPU
# firmware at its runtime lookup path so a raw fastboot vendor flash works;
# the existing variant files remain for the recovery OTA flow.
PRODUCT_COPY_FILES += \
    vendor/lenovo/TB8703N/proprietary/vendor/firmware/variant/msm/a506_zap.b00:$(TARGET_COPY_OUT_VENDOR)/firmware/a506_zap.b00 \
    vendor/lenovo/TB8703N/proprietary/vendor/firmware/variant/msm/a506_zap.b01:$(TARGET_COPY_OUT_VENDOR)/firmware/a506_zap.b01 \
    vendor/lenovo/TB8703N/proprietary/vendor/firmware/variant/msm/a506_zap.b02:$(TARGET_COPY_OUT_VENDOR)/firmware/a506_zap.b02 \
    vendor/lenovo/TB8703N/proprietary/vendor/firmware/variant/msm/a506_zap.elf:$(TARGET_COPY_OUT_VENDOR)/firmware/a506_zap.elf \
    vendor/lenovo/TB8703N/proprietary/vendor/firmware/variant/msm/a506_zap.mdt:$(TARGET_COPY_OUT_VENDOR)/firmware/a506_zap.mdt

# Inherit the proprietary files
$(call inherit-product, vendor/lenovo/TB8703N/TB8703N-vendor.mk)
