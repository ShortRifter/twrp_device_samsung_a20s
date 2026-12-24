# Copyright (C) 2026 The TWRP Open Source Project
# SPDX-License-Identifier: Apache-2.0

# Inherit the common 64-bit product configuration.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)

# Device configuration
$(call inherit-product, device/samsung/a20s/device.mk)

# TWRP common configuration
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_DEVICE := a20s
PRODUCT_NAME := twrp_a20s
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A207F
PRODUCT_MANUFACTURER := samsung
