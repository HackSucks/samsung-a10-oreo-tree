# Smasnug A10 device tree modified for Oreo. by HackSucks, 2025 :3


DEVICE_PATH := device/samsung/a10

# Asserts
TARGET_OTA_ASSERT_DEVICE := a10,a10dd

# Kernel
TARGET_KERNEL_CONFIG := exynos7885-a10_defconfig

# Display
TARGET_SCREEN_DENSITY := 280

# Partitions
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 55574528 # 55MB
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 3556769792 # 3.31GB
BOARD_CACHEIMAGE_PARTITION_SIZE := 157286400

# some required thingies for 8.1
TARGET_NO_RECOVERY := false
BOARD_BUILD_SYSTEM_ROOT_IMAGE := false

TARGET_USES_64_BIT_BINDER := false

TARGET_HW_DISK_ENCRYPTION := false
TARGET_USERIMAGES_USE_EXT4 := true

SELINUX_IGNORE_NEVERALLOWS := true

TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := cortex-a53

# Inherit common board flags
include device/samsung/universal7885-common/BoardConfigCommon.mk
