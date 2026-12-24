# Copyright (C) 2026 The OrangeFox Recovery Project
# SPDX-License-Identifier: GPL-3.0-or-later

# Release name
PRODUCT_RELEASE_NAME := a20s
DEVICE_PATH := device/samsung/$(PRODUCT_RELEASE_NAME)

# Inherit from the A20s device configuration.
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# Inherit optional OrangeFox-specific device settings when present.
$(call inherit-product-if-exists, $(DEVICE_PATH)/fox_a20s.mk)

# Inherit common TWRP/OrangeFox product configuration.
$(call inherit-product, vendor/twrp/config/common.mk)

# Device identity; keep these after all inclusions.
PRODUCT_NAME := twrp_$(PRODUCT_RELEASE_NAME)
PRODUCT_DEVICE := $(PRODUCT_RELEASE_NAME)
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung
PRODUCT_MODEL := SM-A207F
