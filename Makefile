# $OpenBSD$
#
# Copy this directory to /usr/ports/emulators/pcsx2 and add
#   SUBDIR += pcsx2
# to /usr/ports/emulators/Makefile, then:
#   cd /usr/ports/emulators/pcsx2 && make install clean

ONLY_FOR_ARCHS =	amd64

USE_WXNEEDED =		Yes
USE_NOBTCFI =		Yes

COMMENT =		Sony PlayStation 2 emulator

V =			2.6.3
GH_ACCOUNT =		PCSX2
GH_PROJECT =		pcsx2
GH_TAGNAME =		v${V}

CATEGORIES =		emulators

HOMEPAGE =		https://pcsx2.net/

# GPLv3+
PERMIT_PACKAGE =	Yes

# DT_NEEDED from the working v2.6.3 pcsx2-qt binary (+ EGL from OpenGL).
# avcodec/shaderc/vulkan are dlopen'd, not listed here.
WANTLIB += ${COMPILER_LIBCXX} EGL GL X11 Xext Xi Xrandr Xrender
WANTLIB += Qt6Core Qt6Gui Qt6Network Qt6OpenGL Qt6Qml Qt6Quick
WANTLIB += Qt6QuickControls2 Qt6Widgets SDL3 c curl dbus-1 freetype
WANTLIB += jpeg kddockwidgets-qt6 lz4 m pcap png pthread plutovg
WANTLIB += plutosvg webp xkbcommon z zstd

COMPILER =		base-clang

MODULES =		devel/cmake \
			x11/qt6

# upstream git-style patches (a/ b/)
PATCH_STRIP =		-p1

# Same flags as ~/pcsx2-openbsd/build-pcsx2.sh, plus PACKAGE_MODE so
# cmake --install puts pcsx2-qt in PREFIX/bin and resources in share/PCSX2.
CONFIGURE_ARGS =	-DWAYLAND_API=OFF \
			-DX11_API=ON \
			-DENABLE_TESTS=OFF \
			-DUSE_VTUNE=OFF \
			-DUSE_BACKTRACE=OFF \
			-DUSE_VULKAN=ON \
			-DUSE_OPENGL=ON \
			-DPACKAGE_MODE=ON

# cmake module already passes CFLAGS/CXXFLAGS and CMAKE_BUILD_TYPE=Release.
CFLAGS +=		-isystem ${X11BASE}/include
CXXFLAGS +=		-isystem ${X11BASE}/include

# qt6.port.mk already adds qtbase, qttools, vulkan-headers.
BUILD_DEPENDS +=	graphics/ffmpeg \
			graphics/shaderc \
			x11/qt6/qtsvg

LIB_DEPENDS =		archivers/lz4 \
			archivers/zstd \
			devel/sdl3 \
			graphics/jpeg \
			graphics/libwebp \
			graphics/plutosvg \
			graphics/png \
			net/curl \
			x11/dbus \
			x11/kddockwidgets \
			x11/qt6/qtdeclarative \
			x11/xkbcommon

RUN_DEPENDS =		devel/desktop-file-utils \
			graphics/ffmpeg \
			graphics/shaderc \
			graphics/vulkan-loader \
			x11/gtk+4,-guic \
			x11/qt6/qtsvg

NO_TEST =		Yes

MODCMAKE_POLICY_VERSION_OVERRIDE = Yes

post-install:
	${INSTALL_DATA_DIR} ${PREFIX}/share/applications
	${INSTALL_DATA} ${FILESDIR}/pcsx2-qt.desktop \
		${PREFIX}/share/applications/
	${INSTALL_DATA_DIR} ${PREFIX}/share/icons/hicolor/scalable/apps
	${INSTALL_DATA} ${WRKSRC}/pcsx2-qt/resources/icons/PCSX2logo.svg \
		${PREFIX}/share/icons/hicolor/scalable/apps/PCSX2.svg

.include <bsd.port.mk>
