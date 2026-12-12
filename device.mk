#
# OPPO Watch X (OWW231) device config
#
# recovery/root/** 由 TARGET_RECOVERY_DEVICE_DIRS 自动拷进 recovery ramdisk：
#   recovery/root/system/etc/{recovery,twrp}.fstab   mount / fastbootd 用
#   recovery/root/init.recovery.qcom*.rc             建 /dev/block 链接、UDC 名兜底
#   recovery/root/system/bin/rebootedl.sh            EDL 兜底脚本
#

LOCAL_PATH := device/oppo/OWW231

# TWRP 认设备名用，避免刷入时提示不匹配
PRODUCT_PROPERTY_OVERRIDES += \
    ro.twrp.target.devices=OWW231

# 解密二进制经 GitHub 网页上传时被拍平到仓库根目录，构建解析到这里时先归位，
# 否则 TARGET_RECOVERY_DEVICE_DIRS 拷 recovery/root 时它们不在该在的位置。
$(shell cd $(LOCAL_PATH) && mkdir -p recovery/root/system/bin recovery/root/system/lib/hw && \
  for f in qseecomd android.hardware.keymaster@4.1-service-qti android.hardware.gatekeeper@1.0-service-qti; do \
    [ -f $$f ] && mv -f $$f recovery/root/system/bin/; done; \
  [ -f android.hardware.gatekeeper@1.0-impl-qti.so ] && mv -f android.hardware.gatekeeper@1.0-impl-qti.so recovery/root/system/lib/hw/; \
  for f in libQBTA_handler.so libQSEEComAPI.so libdiag.so libdrmfs.so libion.so libkeymasterdeviceutils.so libkeymasterutils.so libqcbor.so libqtikeymaster4.so libxml2.so vendor.qti.hardware.powerstateservice@1.0.so; do \
    [ -f $$f ] && mv -f $$f recovery/root/system/lib/; done; \
  chmod 0755 recovery/root/system/bin/qseecomd recovery/root/system/bin/android.hardware.keymaster@4.1-service-qti recovery/root/system/bin/android.hardware.gatekeeper@1.0-service-qti 2>/dev/null; true)
