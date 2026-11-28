#!/bin/bash
# shortcut: GCC 15.2.0 mingw-w64 ICEs in choose_baseaddr during LTO; re-enable win64 when GCC fixes it
if [[ $TARGET != win* ]]; then
    FF_CONFIGURE="$FF_CONFIGURE --enable-lto"

    ffbuild_dockeraddin() {
        to_df 'ENV CFLAGS="$CFLAGS -flto=auto" CXXFLAGS="$CXXFLAGS -flto=auto" LDFLAGS="$LDFLAGS -flto=auto"'
        to_df 'ENV FFBUILD_TARGET_FLAGS="$FFBUILD_TARGET_FLAGS --ar=${FFBUILD_TOOLCHAIN}-gcc-ar --nm=${FFBUILD_TOOLCHAIN}-gcc-nm --ranlib=${FFBUILD_TOOLCHAIN}-gcc-ranlib"'
    }
fi
