# Copyright (C) 2006 The Android Open Source Project
# SPDX-FileCopyrightText: 2026 eightscrow
# SPDX-License-Identifier: Apache-2.0

# AOSP's rild linked against the Samsung libril (libril-samsung, a Soong
# module), installed and started in place of AOSP's rild, which links AOSP's
# libril.

LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)

LOCAL_MODULE := rild-samsung
# AOSP's telephony_vendor.mk installs rild.
LOCAL_OVERRIDES_MODULES := rild
LOCAL_VENDOR_MODULE := true
LOCAL_MODULE_RELATIVE_PATH := hw
LOCAL_SRC_FILES := \
    ../../../ril/rild/rild.c \
    sdk_version.c
LOCAL_SHARED_LIBRARIES := \
    libcutils \
    libdl \
    liblog \
    libril-samsung
LOCAL_WHOLE_STATIC_LIBRARIES := librilutils
LOCAL_CFLAGS := \
    -DRIL_SHLIB \
    -Wall \
    -Wextra \
    -Werror \
    -DPRODUCT_COMPATIBLE_PROPERTY
LOCAL_INIT_RC := rild-samsung.rc

include $(BUILD_EXECUTABLE)
