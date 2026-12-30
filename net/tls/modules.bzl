def register_modules(registry):
    registry.register(
        name = "net/tls/tls",
        out = "tls.ko",
        config = "CONFIG_TLS",
        srcs = [
            # do not sort
            "net/tls/tls_main.c",
            "net/tls/tls_sw.c",
            "net/tls/tls_proc.c",
            "net/tls/trace.c",
            "net/tls/tls_strp.c",
            "net/tls/tls.h",
            "net/tls/trace.h",
        ],
        conditional_srcs = {
            "CONFIG_TLS_DEVICE": {
                True: [
                    # do not sort
                    "net/tls/tls_device.c",
                    "net/tls/tls_device_fallback.c",
                ],
            },
            "CONFIG_TLS_TOE": {
                True: [
                    # do not sort
                    "net/tls/tls_toe.c",
                ],
            },
        },
    )
