#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# MindTheGapps for Android 17 (cinnamonbun branch).
#
# This is the normal MindTheGapps package list, except that Google's
# SetupWizard (com.google.android.setupwizard) and GmsSetupWizardOverlay are
# intentionally left out. The device keeps LineageSetupWizard, which means the
# initial provisioning flow does not start Google's setup/account activation.
# Google Play services and the Play Store are still installed; users can sign
# in manually from Settings > Passwords & accounts or by opening the Play Store.
#
# This file is based on:
#   vendor/gapps/arm64/arm64-vendor.mk
#   vendor/gapps/common/common-vendor.mk
# with the two excluded modules removed.

PRODUCT_SOONG_NAMESPACES += \
    vendor/gapps/arm64 \
    vendor/gapps/common \
    vendor/gapps/overlay

PRODUCT_PACKAGES += \
    Phonesky \
    libjni_latinimegoogle \
    com.google.android.gmssystem.prodvic \
    MarkupGoogle_v2 \
    SpeechServicesByGoogle \
    Velvet \
    talkback \
    AndroidAutoStub \
    GoogleCalendarSyncAdapter \
    GoogleContactsSyncAdapter \
    GoogleFeedback \
    GooglePartnerSetup \
    GoogleServicesFramework \
    PrebuiltExchange3Google \
    com.google.android.dialer.support \
    allowed_apex_com.google.android.gmssystem.xml \
    com.google.android.dialer.support.xml \
    d2d_cable_migration_feature.xml \
    default-permissions-google.xml \
    default-permissions-mtg.xml \
    gapps.rc \
    gms_fsverity_cert.der \
    google-hiddenapi-package-allowlist.xml \
    google.xml \
    privapp-permissions-google-product.xml \
    privapp-permissions-google-system_ext.xml \
    privapp-permissions-mtg.xml \
    sysconfig-mtg.xml \
    GoogleRestore \
    Wellbeing \
    wellbeing.xml \
    GmsOverlay \
    GmsSettingsOverlay \
    GmsSettingsProviderOverlay
