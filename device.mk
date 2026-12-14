#Inherit from vendor
$(call inherit-product-if-exists, vendor/samsung/j5xnlte/j5xnlte-vendor.mk)

# Inherit from common
$(call inherit-product, device/samsung/j5x-common/device-common.mk)

LOCAL_PATH := device/samsung/j5xnlte

# System properties
-include $(LOCAL_PATH)/system_prop.mk

# Common overlay
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# J510FN extras
PRODUCT_PACKAGES += Email Exchange2 Recorder Calendar Gallery2 DeskClock Contacts Dialer Messaging ExactCalculator Jelly Eleven
PRODUCT_PROPERTY_OVERRIDES += persist.sys.timezone=Europe/Paris ro.config.zram.enabled=true
