# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit desktop distutils-r1 systemd udev xdg

DESCRIPTION="Lighting, macros and key remapping for the Sharkoon SKILLER MECH SGK3 keyboard"
HOMEPAGE="https://github.com/thiagovespa/sgk3-rgb"

if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/thiagovespa/sgk3-rgb.git"
else
	SRC_URI="https://github.com/thiagovespa/sgk3-rgb/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
fi

LICENSE="MIT"
SLOT="0"
IUSE="+gui"

# The command-line tool (sgk3) needs only the Python standard library.
RDEPEND="
	gui? (
		dev-python/pygobject:3[cairo,${PYTHON_USEDEP}]
		>=gui-libs/gtk-4.10:4[introspection]
		>=gui-libs/libadwaita-1.5:1[introspection]
		x11-libs/pango[introspection]
	)
"

DOCS=( README.md PROTOCOL.md )

python_install_all() {
	distutils-r1_python_install_all

	udev_dorules 70-sgk3.rules
	# Day/night profile switch; enabled per user:
	#   systemctl --user enable --now sgk3-auto.timer
	if [[ -d data/systemd ]]; then
		systemd_douserunit data/systemd/sgk3-auto.service data/systemd/sgk3-auto.timer
	fi

	if use gui; then
		domenu data/io.github.thiagovespa.sgk3.desktop
	else
		rm "${ED}"/usr/bin/sgk3-gui || die
		find "${ED}" -name 'sgk3-gui' -delete || die
	fi
}

pkg_postinst() {
	udev_reload
	xdg_pkg_postinst

	elog "The udev rule gives the logged-in user access to the keyboard's"
	elog "configuration interface only. Replug the keyboard, or run:"
	elog "  udevadm trigger --subsystem-match=hidraw"
	elog
	elog "To switch between a day and a night profile automatically, see"
	elog "/usr/lib/systemd/user/sgk3-auto.service and run:"
	elog "  systemctl --user enable --now sgk3-auto.timer"
	elog
	elog "Close OpenRGB (or any other RGB tool) before using sgk3: commands from"
	elog "two programs at the same time make the keyboard firmware reset."
}

pkg_postrm() {
	udev_reload
	xdg_pkg_postrm
}
