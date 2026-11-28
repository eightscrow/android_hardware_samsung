# Copyright 2006 The Android Open Source Project

LOCAL_PATH:= $(call my-dir)
include $(CLEAR_VARS)

LOCAL_SRC_FILES:= \
    secril-client.cpp

LOCAL_SHARED_LIBRARIES := \
    libutils \
    libbinder \
    libcutils \
    libhardware_legacy \
    liblog \
    librilutils

LOCAL_CFLAGS := 

ifneq ($(filter m7450 mdm9x35 ss333 xmm7260,$(BOARD_MODEM_TYPE)),)
ifneq ($(BOARD_SECRIL_LEGACY_AUDIO_PATH),true)
LOCAL_CFLAGS += -DSAMSUNG_NEXT_GEN_MODEM
endif
endif

ifeq ($(TARGET_USES_VND_SECRIL), true)
LOCAL_CFLAGS += -DUSES_VND_SECRIL
endif

LOCAL_MODULE:= libsecril-client
LOCAL_VENDOR_MODULE := true
LOCAL_C_INCLUDES += hardware/ril/include

include $(BUILD_SHARED_LIBRARY)
