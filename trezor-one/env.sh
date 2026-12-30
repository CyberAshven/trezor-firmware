# Trezor One emulator, built and run without installing anything on the host.
# TOOLS: this folder. REPO: a trezor-firmware checkout. VENV: its Python environment.
# TOOLS/sdl/root holds the unpacked Debian packages libsdl3-0, libsdl3-dev, libsndio7.0,
# libprotobuf32t64, libprotobuf-dev, libprotoc32t64 and protobuf-compiler
# (apt-get download, then dpkg-deb -x FILE.deb sdl/root).
: "${TOOLS:?}" "${REPO:?}" "${VENV:?}"
R=$TOOLS/sdl/root
export LD_LIBRARY_PATH=$R/usr/lib/x86_64-linux-gnu
export PKG_CONFIG_PATH=$TOOLS/pc
export PATH=$VENV/bin:$R/usr/bin:$PATH
export EMULATOR=1 DEBUG_LINK=1 MAKEFLAGS=-j8 SDL_VIDEO_DRIVER=dummy SDL_AUDIO_DRIVER=dummy SDL_VIDEODRIVER=dummy
export PKG_CONFIG_ALLOW_SYSTEM_CFLAGS=1 PKG_CONFIG_ALLOW_SYSTEM_LIBS=1
unset PKG_CONFIG_SYSROOT_DIR; export CFLAGS=-Wno-error=attributes
