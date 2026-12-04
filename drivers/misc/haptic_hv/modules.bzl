# SPDX-License-Identifier: GPL-2.0-only

def register_modules(registry):
    registry.register(
        name = "drivers/misc/haptic_hv/haptic",
        out = "haptic.ko",
        config = "CONFIG_AWINIC_HAPTIC_HV",
        srcs = [
            # do not sort
            "drivers/misc/haptic_hv/aw8671x.c",
            "drivers/misc/haptic_hv/aw8672x.c",
            "drivers/misc/haptic_hv/aw8692x.c",
            "drivers/misc/haptic_hv/aw8693x.c",
            "drivers/misc/haptic_hv/aw8693xs.c",
            "drivers/misc/haptic_hv/aw869x.c",
            "drivers/misc/haptic_hv/aw869xx.c",
            "drivers/misc/haptic_hv/haptic_hv.c",
            "drivers/misc/haptic_hv/haptic_hv.h",
            "drivers/misc/haptic_hv/haptic_hv_reg.h",
        ],
        deps = [
            # do not sort
            "drivers/soc/qcom/smem",
        ],
    )
