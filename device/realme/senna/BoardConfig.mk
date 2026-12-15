#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Partitions
BOARD_SUPER_PARTITION_SIZE := 14495514624

# Include the common OEM chipset BoardConfig.
include device/oneplus/sm8450-common/BoardConfigCommon.mk

DEVICE_PATH := device/realme/senna

# Boot animation
TARGET_BOOTANIMATION := $(DEVICE_PATH)/bootanimation/bootanimation.zip

# Magisk-patched boot image. The build re-signs it with the ROM's AVB key.
BOARD_PREBUILT_BOOTIMAGE := $(DEVICE_PATH)/prebuilt/boot/magisk_patched-31100_fCKzQ.img

# Allow Android to finish booting if the sensor or AGM HAL never registers.
BOARD_BOOTCONFIG += androidboot.hal_registration_timeout_ms=15000

# Assert
TARGET_OTA_ASSERT_DEVICE := RE5860,REE2B2L1

# Display
TARGET_SCREEN_DENSITY := 450

# Kernel
TARGET_KERNEL_ADDITIONAL_FLAGS += CONFIG_SENNA_DTB=y
TARGET_KERNEL_ADDITIONAL_FLAGS += OPLUS_VND_ENV_PW_X5_COMPATIBLE=yes

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/properties/odm.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/properties/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/properties/vendor.prop

# Recovery
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 103

# SEPolicy
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# Include the proprietary files BoardConfig.
include vendor/realme/senna/BoardConfigVendor.mk
