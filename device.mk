DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

TARGET_BOARD_CAMERA_COUNT := 2
TARGET_BOARD_HAS_FP := false
TARGET_LOCAL_ARCH := arm64

# Inherit common device configuration
$(call inherit-product, device/samsung/universal7885-common/universal7885-common.mk)

# vendor added not as treble like by user

$(call inherit-product, frameworks/native/build/phone-xhdpi-2048-dalvik-heap.mk)

# USB not with 8.1!

# Sensors too

TARGET_SCREEN_HEIGHT := 1520
TARGET_SCREEN_WIDTH := 720
# some legacy things :3
PRODUCT_PROPERTY_OVERRIDES += \
    ro.secure=0 \
    ro.adb.secure=0 \
    ro.debuggable=1 \
    persist.sys.usb.config=mtp,adb


# legacy fstab :>
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/fstab.a10:root/fstab.a10

