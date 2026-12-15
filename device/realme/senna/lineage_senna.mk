#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from senna device
$(call inherit-product, device/realme/senna/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_senna
PRODUCT_DEVICE := senna
PRODUCT_MANUFACTURER := realme
PRODUCT_BRAND := realme
# Default identity: realme GT Neo5 150W (RMX3706, CN).
PRODUCT_MODEL := RMX3706

PRODUCT_GMS_CLIENTID_BASE := android-realme

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi-user 16 BP2A.250605.015 1778334414000 release-keys" \
    BuildFingerprint=realme/RMX3706/RE5860:16/BP2A.250605.015/T.4da87bf-29dc953-29e3471:user/release-keys \
    DeviceName=RE5860 \
    DeviceProduct=RMX3706 \
    SystemDevice=RE5860 \
    SystemName=RMX3706
