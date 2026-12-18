# Copyright 2020-2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools bash-completion-r1 flag-o-matic go-module linux-info readme.gentoo-r1 systemd tmpfiles xdg-utils

DESCRIPTION="Service and tools for management of snap packages"
HOMEPAGE="http://snapcraft.io/"

# 2.77 needed a vendor-refresh workaround here (stale go-tpm2/secboot/
# go-efilib versions, and a missing cilium/ebpf) because its release
# tarball's vendor/ tree lagged its own go.mod. 2.77.1's tarball ships a
# self-consistent vendor/ tree (all of those already match go.mod), so
# none of that is needed any more; see git history if it recurs.
SRC_URI="https://github.com/snapcore/snapd/releases/download/${PV}/snapd_${PV}.vendor.tar.xz -> ${P}.tar.xz"
MY_PV=${PV}
KEYWORDS="~amd64"

LICENSE="GPL-3 Apache-2.0 BSD BSD-2 LGPL-3-with-linking-exception MIT"
SLOT="0"
IUSE="apparmor +forced-devmode gtk kde systemd"
REQUIRED_USE="!forced-devmode? ( apparmor ) systemd"

CONFIG_CHECK="~CGROUPS
		~CGROUP_DEVICE
		~CGROUP_FREEZER
		~NAMESPACES
		~SQUASHFS
		~SQUASHFS_ZLIB
		~SQUASHFS_LZO
		~SQUASHFS_XZ
		~BLK_DEV_LOOP
		~SECCOMP
		~SECCOMP_FILTER"

RDEPEND="
	sys-libs/libseccomp:=
	apparmor? (
		sec-policy/apparmor-profiles
		sys-apps/apparmor:=
	)
	dev-libs/glib
	virtual/libudev
	systemd? ( sys-apps/systemd )
	sys-libs/libcap:=
	sys-fs/squashfs-tools[lzma,lzo]"

DEPEND="${RDEPEND}"

BDEPEND="
	>=dev-lang/go-1.9
	app-arch/unzip
	dev-python/docutils
	sys-devel/gettext
	sys-fs/xfsprogs"

PDEPEND="
	sys-auth/polkit
	gtk? ( gnome-extra/polkit-gnome )
	kde? ( kde-plasma/polkit-kde-agent )
"

README_GENTOO_SUFFIX=""

pkg_setup() {
	if use apparmor; then
		CONFIG_CHECK+=" ~SECURITY_APPARMOR"
	fi
	linux-info_pkg_setup

	# Seems to have issues building with -O3, switch to -O2
	replace-flags -O3 -O2
}

src_unpack() {
	default

	# Upstream is inconsistent about the release tarball's own root
	# directory: some releases (e.g. 2.77) nest it one level under
	# "snapd_${PV}.vendor/" instead of shipping "${P}" directly at the top
	# level (2.77.1 and others). Normalize to the flat layout so S can
	# stay at its default instead of hardcoding a path that breaks
	# whenever upstream's packaging choice flips again.
	if [[ ! -d "${WORKDIR}/${P}" && -d "${WORKDIR}/snapd_${PV}.vendor/${P}" ]]; then
		mv "${WORKDIR}/snapd_${PV}.vendor/${P}" "${WORKDIR}/${P}" || die
	fi
}

src_prepare() {
	default
	# Update apparmor profile to allow libtinfow.so*
	sed -i 's/libtinfo/libtinfo{,w}/' \
		"cmd/snap-confine/snap-confine.apparmor.in" || die

	if ! use forced-devmode; then
		sed -e 's#return !apparmorFull#if !apparmorFull {\n\t\tpanic("USE=forced-devmode is disabled")\n\t}\n\treturn false#' \
			-i "sandbox/forcedevmode.go" || die
		grep -q 'panic("USE=forced-devmode is disabled")' "sandbox/forcedevmode.go" || die "failed to disable forced-devmode"
	fi

	sed -i 's:command -v git >/dev/null:false:' -i "mkversion.sh" || die

	./mkversion.sh "${PV}"
	pushd "cmd" >/dev/null || die
	eautoreconf
}

src_configure() {
	SNAPD_MAKEARGS=(
		"BINDIR=${EPREFIX}/usr/bin"
		"DBUSSERVICESDIR=${EPREFIX}/usr/share/dbus-1/services"
		"LIBEXECDIR=${EPREFIX}/usr/lib"
		"SNAP_MOUNT_DIR=${EPREFIX}/var/lib/snapd/snap"
		"SYSTEMDSYSTEMUNITDIR=$(systemd_get_systemunitdir)"
	)
	# CFLAGS may contain -flto=* (e.g. thin LTO). Handing those to cgo makes
	# every host object LLVM bitcode, which the external linker invoked by
	# the go tool (clang -> default ld, no LTO plugin) cannot read:
	# "file format not recognized". Upstream does not LTO either; drop it.
	filter-flags '-flto*'
	export CGO_ENABLED="1"
	export CGO_CFLAGS="${CFLAGS}"
	export CGO_CPPFLAGS="${CPPFLAGS}"
	export CGO_CXXFLAGS="${CXXFLAGS}"

	pushd "${S}/cmd" >/dev/null || die
	econf --libdir="${EPREFIX}/usr/lib" \
		--libexecdir="${EPREFIX}/usr/lib/snapd" \
		$(use_enable apparmor) \
		--enable-nvidia-biarch \
		--with-snap-mount-dir="${EPREFIX}/var/lib/snapd/snap"
}

src_compile() {
	export -n GOCACHE XDG_CACHE_HOME
	export GOBIN="${S}/bin"

	local file
	for file in "${S}/po/"*.po; do
		msgfmt "${file}" -o "${file%.po}.mo" || die
	done

	emake -C "${S}/data" "${SNAPD_MAKEARGS[@]}"

	local -a flags=(-buildmode=pie -ldflags "-s -linkmode external -extldflags '${LDFLAGS}'" -trimpath)
	local -a staticflags=(-buildmode=pie -ldflags "-s -linkmode external -extldflags '${LDFLAGS} -static'" -trimpath)

	# Unlike 2.76.3, "snap" is no longer a Go binary at all (cmd/snap was
	# removed upstream); the CLI entrypoint is now the small C
	# cmd/snap-cli-wrap program, which just execs the snapd binary itself
	# (see snap-cli-wrap.c). It's built by the autotools "cmd" tree (see
	# src_install) and installed separately below, not via go build here.
	#
	# 2.78 ("multi-entry snapd") went further and folded several more
	# former standalone cmd/ Go binaries into the main snapd/snapctl
	# binaries as argv0/argv1-dispatched tools (see cmd/snapd/main.go's
	# toolMains and cmd/snapctl/main.go): snapd-apparmor, snap-preseed,
	# snap-recovery-chooser, snap-gpio-helper and snap-fde-keymgr are now
	# dispatched from inside the snapd binary itself (via the new
	# cmd/snapd-tool-wrap C multi-call wrapper, built by the autotools
	# "cmd" tree and hardlinked under each tool name below), and snap-exec
	# is now dispatched from inside the snapctl binary (via a plain
	# argv0 check, so a plain hardlink to snapctl is enough -- no wrapper
	# needed). None of those five tool names are `go build`-able targets
	# any more; attempting to build them individually fails with
	# "import lookup disabled by -mod=vendor" since their cmd/<name>
	# directories no longer exist.
	local cmd
	for cmd in snapd snap-bootstrap snap-failure snap-repair snap-seccomp; do
		go build ${GOFLAGS} -mod=vendor -o "${GOBIN}/${cmd}" "${flags[@]}" \
		    -v -x "github.com/snapcore/${PN}/cmd/${cmd}"
		[[ -e "${GOBIN}/${cmd}" ]] || die "failed to build ${cmd}"
	done
	for cmd in snapctl snap-update-ns; do
		go build ${GOFLAGS} -mod=vendor -o "${GOBIN}/${cmd}" "${staticflags[@]}" \
		    -v -x "github.com/snapcore/${PN}/cmd/${cmd}"
		[[ -e "${GOBIN}/${cmd}" ]] || die "failed to build ${cmd}"
	done
}

src_install() {
	emake -C "${S}/data" install "${SNAPD_MAKEARGS[@]}" DESTDIR="${D}"
	emake -C "${S}/cmd" install "${SNAPD_MAKEARGS[@]}" DESTDIR="${D}"

	if use apparmor; then
		mv "${ED}/etc/apparmor.d/usr.lib.snapd.snap-confine"{,.real} || die
		keepdir /var/lib/snapd/apparmor/profiles
	fi
	keepdir /var/lib/snapd/{apparmor/snap-confine,cache,cookie,snap,void}
	fperms 700 /var/lib/snapd/{cache,cookie}

	dobin "${GOBIN}/snapctl"
	# "snap" is the C snap-cli-wrap binary now, not a Go build; see
	# src_compile for why. It's a noinst_PROGRAM (built by the emake -C
	# cmd install above as part of "all", but not auto-installed), so
	# install it explicitly as /usr/bin/snap, matching upstream's own
	# packaging (see packaging/fedora/snapd.spec).
	newbin "${S}/cmd/snap-cli-wrap/snap-cli-wrap" snap
	ln "${ED}/usr/bin/snapctl" "${ED}/usr/lib/snapd/snapctl" || die
	# snap-exec is dispatched from inside the snapctl binary itself now
	# (see cmd/snapctl/main.go); a plain hardlink under the name it's
	# invoked as is all that's needed, same as the snapctl one above.
	ln "${ED}/usr/lib/snapd/snapctl" "${ED}/usr/lib/snapd/snap-exec" || die

	exeinto /usr/lib/snapd
	doexe "${GOBIN}/"{snapd,snap-bootstrap,snap-failure,snap-repair,snap-seccomp,snap-update-ns} \
		"${S}/"{cmd/snap-discard-ns/snap-discard-ns,cmd/snap-mgmt/snap-mgmt} \
		"${S}/data/completion/bash/"{complete.sh,etelpmoc.sh,}

	# snapd-tool-wrap (emake -C cmd install above, via libexec_PROGRAMS,
	# already dropped the wrapper binary itself at
	# /usr/lib/snapd/snapd-tool-wrap) is a generic multi-call wrapper:
	# basename(argv[0]) picks the tool, and it execs the real snapd
	# binary with argv[0]="snapd" argv[1]=<tool-name> for dispatch (see
	# cmd/snapd-tool-wrap/snapd-tool-wrap.c and cmd/snapd/main.go's
	# toolMains). Hardlink it under each merged tool's former standalone
	# binary name.
	local tool
	for tool in snapd-apparmor snap-preseed snap-recovery-chooser snap-gpio-helper snap-fde-keymgr; do
		ln "${ED}/usr/lib/snapd/snapd-tool-wrap" "${ED}/usr/lib/snapd/${tool}" || die
	done

	dobashcomp "${S}/data/completion/bash/snap"

	insinto /usr/share/zsh/site-functions
	doins "${S}/data/completion/zsh/_snap"

	insinto "/usr/share/polkit-1/actions"
	doins "${S}/data/polkit/io.snapcraft.snapd.policy"

	dodoc "${S}/packaging/ubuntu-16.04/changelog"
	domo "${S}/po/"*.mo

	readme.gentoo_create_doc
}

pkg_postinst() {
	readme.gentoo_print_elog
	xdg_desktop_database_update
	tmpfiles_process snapd.conf

	cat "${EPREFIX}/usr/lib/snapd/snap-confine.caps" | setcap - "${EPREFIX}/usr/lib/snapd/snap-confine"
	cat "${EPREFIX}/usr/lib/snapd/snap-confine.caps" | setcap -v - "${EPREFIX}/usr/lib/snapd/snap-confine"

	if use apparmor && [[ -z ${ROOT} && -e /sys/kernel/security/apparmor/profiles &&
		$(wc -l < /sys/kernel/security/apparmor/profiles) -gt 0 ]]; then
		apparmor_parser -r "${EPREFIX}/etc/apparmor.d/usr.lib.snapd.snap-confine.real"
	fi
}

pkg_postrm() {
	xdg_desktop_database_update
}
