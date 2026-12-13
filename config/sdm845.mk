# SPDX-License-Identifier: GPL-2.0-only
#
# Settings for compiling the SDM845 (fajita) camera architecture.
#
# SDM845 uses the VFE170 ISP (qcom,vfe170), CSID170, CSIPHY v1.0, CCI,
# cam_cdm170, cam_jpeg (enc + dma), cam_fd41, the A5/BPS/IPE ICP block and
# the on-SoC cam_smmu.  There is no IFE/TFE/SFE on this SoC, so the IFE
# feature macro stays off and the VFE17x implementation is used instead.

# Localized KCONFIG settings
CONFIG_SPECTRA_FD := y
CONFIG_SPECTRA_ISP := y
CONFIG_SPECTRA_ICP := y
CONFIG_SPECTRA_JPEG := y
CONFIG_SPECTRA_LRME := y
CONFIG_SPECTRA_SENSOR := y
# The board flash is a PMI8998 flash/torch LED driven by leds-qpnp-flash-v2;
# enable the camera flash subdriver so the "qcom,camera-flash" node binds.
CONFIG_LEDS_QPNP_FLASH_V2 := y
# cam_ife_hw_mgr.c implements both the IFE and the VFE17x manager and is
# compiled unconditionally by the SPECTRA_ISP block.  The header only stubs
# cam_ife_hw_mgr_init() when this macro is absent, so it must be set here
# even though SDM845 has VFE hardware instead of IFE.
CONFIG_SPECTRA_CAMERA_IFE := y
# cam_soc_util.c always references the Cx iPeak helpers; the module is built
# by the kernel config and its DT property is optional on this board.
CONFIG_QCOM_CX_IPEAK := y
# Link the native ICC backend into camera when providers are external modules.
CONFIG_INTERCONNECT_QCOM := y

# Flags to pass into C preprocessor
ccflags-y += -DCONFIG_SPECTRA_FD=1
ccflags-y += -DCONFIG_SPECTRA_ISP=1
ccflags-y += -DCONFIG_SPECTRA_ICP=1
ccflags-y += -DCONFIG_SPECTRA_JPEG=1
ccflags-y += -DCONFIG_SPECTRA_LRME=1
ccflags-y += -DCONFIG_SPECTRA_SENSOR=1
ccflags-y += -DCONFIG_SPECTRA_CAMERA_IFE=1
