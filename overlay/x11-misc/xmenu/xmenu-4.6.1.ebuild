# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit toolchain-funcs

DESCRIPTION="XMenu: desktop menu for X11"
HOMEPAGE="https://github.com/phillbush/xfiles"
SRC_URI="https://github.com/phillbush/xmenu/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~x86"
IUSE="xinerama"

RDEPEND="
	x11-libs/libX11
	x11-libs/libXft
	x11-libs/libXrender
	media-libs/imlib2
	media-libs/fontconfig
	xinerama? ( x11-libs/libXinerama )
"
DEPEND="
	${RDEPEND}
	media-libs/freetype
"

DOC_CONTENTS="XMenu is a desktop menu utility for the X11 window system.
XMenu receives a menu specification in stdin, shows a menu for the user
to select one of the options, and outputs the selected option to stdout."

PATCHES=(
	"${FILESDIR}"/clean-makefile.patch
)

src_compile() {
	pkg-config --cflags --libs x11 xft xrender imlib2
	emake CC="$(tc-getCC)" \
		FREETYPEINC=/usr/include/freetype2
		XINERAMA="$(usex xinerama 1 0)"
}

src_install() {
	emake DESTDIR="${D}" \
		PREFIX="${EPREFIX}/usr" \
		MANPREFIX="${EPREFIX}/usr/share/man" \
		install
}
