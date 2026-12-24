# Copyright (C) 2026 The OrangeFox Recovery Project
# SPDX-License-Identifier: GPL-3.0-or-later

PRODUCT_RELEASE_NAME := a20s
DEVICE_PATH := device/samsung/$(PRODUCT_RELEASE_NAME)

# 64-bit recovery userspace with the device's secondary 32-bit ABI.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

# Device-specific configuration.
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# OrangeFox common product configuration.
$(call inherit-product, vendor/orangefox/config/common.mk)

# Device identity; keep these after inherited makefiles.
PRODUCT_DEVICE := $(PRODUCT_RELEASE_NAME)
PRODUCT_NAME := orangefox_$(PRODUCT_RELEASE_NAME)
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung
PRODUCT_MODEL := SM-A207F
