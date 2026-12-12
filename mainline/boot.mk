# SPDX-License-Identifier: Apache-2.0
# Included by build/make/core/Makefile through BOARD_CUSTOM_BOOTIMG_MK.
tb8703n_initrd := $(TARGET_KERNEL_SOURCE)/m0-initramfs
tb8703n_recipe := $(tb8703n_initrd)/m248
tb8703n_boot_dir := $(TARGET_OUT_INTERMEDIATES)/TB8703N_MAINLINE
tb8703n_arm64 := $(tb8703n_boot_dir)/arch/arm64/boot
tb8703n_image := $(tb8703n_arm64)/Image.gz
tb8703n_dtb := $(tb8703n_arm64)/dts/qcom/msm8953-lenovo-tb8703n.dtb
tb8703n_fw := vendor/lenovo/msm8953-common/proprietary/vendor/firmware
tb8703n_gcc := TB8703/toolchain/gcc-16.1.0-nolibc/aarch64-linux/bin/aarch64-linux-gcc
tb8703n_support := .repo/manifests/support
tb8703n_builder := device/lenovo/TB8703N/mainline/build.sh

$(INSTALLED_KERNEL_TARGET): .KATI_IMPLICIT_OUTPUTS := $(tb8703n_image) $(tb8703n_dtb)
$(INSTALLED_KERNEL_TARGET): .KATI_DEPFILE := $(INSTALLED_KERNEL_TARGET).d
$(INSTALLED_KERNEL_TARGET): $(tb8703n_gcc) $(tb8703n_builder) $(tb8703n_recipe)/build-kernel.sh \
        $(TARGET_KERNEL_SOURCE)/Makefile $(TARGET_KERNEL_CONFIG_EXT) \
        $(tb8703n_initrd)/m246/firmware.sha256 $(tb8703n_fw)/a530_pfp.fw $(tb8703n_fw)/a530_pm4.fw
	@echo "TB8703N: compiling Linux 6.12 and device tree"
	$(hide) /bin/bash $(tb8703n_builder) kernel $(TARGET_KERNEL_SOURCE) $(tb8703n_boot_dir) $@ $(tb8703n_fw)

$(INSTALLED_BOOTIMAGE_TARGET): $(INSTALLED_KERNEL_TARGET) $(tb8703n_image) $(tb8703n_dtb) \
        $(tb8703n_builder) $(tb8703n_initrd)/Makefile $(tb8703n_initrd)/m246/boot.sha256 \
        $(tb8703n_initrd)/tb8703n-m246-camera64c-boot.img $(tb8703n_recipe)/preflight_continuous.py \
        $(tb8703n_recipe)/pack_m248.py $(tb8703n_recipe)/artifacts.sha256 \
        $(wildcard $(tb8703n_recipe)/artifacts/*) $(tb8703n_support)/autodev_stack/eval/preflight_boot_gates.py
	@echo "TB8703N: packaging mainline boot image"
	$(hide) /bin/bash $(tb8703n_builder) boot $(TARGET_KERNEL_SOURCE) $(tb8703n_boot_dir) $@ $(tb8703n_support)
	$(call assert-max-image-size,$@,$(BOARD_BOOTIMAGE_PARTITION_SIZE))

$(call declare-container-license-metadata,$(INSTALLED_BOOTIMAGE_TARGET),SPDX-license-identifier-GPL-2.0-only SPDX-license-identifier-Apache-2.0,restricted notice,$(BUILD_SYSTEM)/LINUX_KERNEL_COPYING build/soong/licenses/LICENSE,"Boot Image",boot)
$(call declare-container-license-deps,$(INSTALLED_BOOTIMAGE_TARGET),$(INSTALLED_KERNEL_TARGET),$(PRODUCT_OUT)/:/)
UNMOUNTED_NOTICE_VENDOR_DEPS += $(INSTALLED_BOOTIMAGE_TARGET)

.PHONY: kernel bootimage-nodeps
kernel: $(INSTALLED_KERNEL_TARGET)
bootimage-nodeps: $(INSTALLED_BOOTIMAGE_TARGET)

# Selecting BOARD_CUSTOM_BOOTIMG_MK also suppresses Android's recovery rule.
# The core makefile has already added the kernel to INTERNAL_RECOVERYIMAGE_ARGS.
ifdef BUILDING_RECOVERY_IMAGE
$(INSTALLED_RECOVERYIMAGE_TARGET): $(recoveryimage-deps)
	$(call build-recoveryimage-target,$@)
endif
