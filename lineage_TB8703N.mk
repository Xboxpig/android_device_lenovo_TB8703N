#
# Copyright (C) 2017-2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_m.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/default_art_config.mk)

# Inherit from TB8703N device
$(call inherit-product, device/lenovo/TB8703N/device.mk)

# Keep this development port debuggable in userdebug builds. This enables the
# explicit Rooted debugging control in Developer options without weakening ADB
# authentication or changing the behavior of user builds.
PRODUCT_NOT_DEBUGGABLE_IN_USERDEBUG :=

$(call enforce-product-packages-exist, \
    AntHalService \
    IPACM_cfg.xml \
    android.hardware.bluetooth.a2dp@1.0.vendor \
    android.hardware.drm@1.4-service.clearkey \
    android.hardware.gnss@2.1-impl-qti \
    android.hardware.gnss@2.1-service-qti \
    android.hardware.usb@1.0-service.basic \
    android.hardware.wifi@1.0-service \
    ipacm \
    libOmxAacEnc \
    libOmxAmrEnc \
    libOmxEvrcEnc \
    libOmxG711Enc \
    libOmxQcelp13Enc \
    libOmxVdec \
    libOmxVenc \
    libc2dcolorconvert \
    libstdc++.vendor \
    vendor.lineage.livedisplay@2.0-service-sdm \
    vendor.lineage.trust@1.0-service)

# Device identifier. This must come after all inclusions
PRODUCT_DEVICE := TB8703N
PRODUCT_NAME := lineage_TB8703N
BOARD_VENDOR := Lenovo
PRODUCT_BRAND := Lenovo
PRODUCT_MODEL := Lenovo TB-8703N
PRODUCT_MANUFACTURER := Lenovo
TARGET_VENDOR := Lenovo

PRODUCT_GMS_CLIENTID_BASE := android-lenovo

# Set BUILD_FINGERPRINT variable to be picked up by both system and vendor build.prop
BUILD_DESC := "msm8953_64-user 6.0.1 MMB29M 764 release-keys"
BUILD_FINGERPRINT := "Lenovo/TB-8703N/TB-8703N:6.0.1/MMB29M/TB-8703N_USR_S038_180905_Q1241_PRC:user/release-keys"
