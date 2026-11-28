/*
 * SPDX-FileCopyrightText: 2026 eightscrow
 * SPDX-License-Identifier: Apache-2.0
 */

#define LOG_TAG "RILD"

#include <log/log.h>
#include <stddef.h>

/*
 * The linker exports this to every namespace; vendor code cannot link
 * libdl_android, which wraps it.
 */
void __loader_android_set_application_target_sdk_version(int target) __attribute__((weak));

/*
 * libsec-ril predates bionic's target SDK checks: from 28 a destroyed mutex
 * aborts the process, and from 30 fdsan errors are fatal. Run below both,
 * and set it before main() loads the blob.
 */
static void __attribute__((constructor)) set_target_sdk_version(void) {
    if (__loader_android_set_application_target_sdk_version == NULL) {
        ALOGW("Cannot set the target SDK version");
        return;
    }
    __loader_android_set_application_target_sdk_version(27);
}
