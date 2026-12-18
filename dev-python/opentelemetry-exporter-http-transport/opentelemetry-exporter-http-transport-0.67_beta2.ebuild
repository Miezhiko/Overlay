# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

MY_P="opentelemetry-python-1.46.2"
SRC_URI="https://github.com/open-telemetry/opentelemetry-python/archive/refs/tags/v1.46.2.tar.gz -> ${MY_P}.gh.tar.gz"
S="${WORKDIR}/${MY_P}/exporter/${PN}"

DESCRIPTION="Shared HTTP transport for OpenTelemetry exporters"
HOMEPAGE="https://opentelemetry.io/ https://github.com/open-telemetry/opentelemetry-python/"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/opentelemetry-api-1.15[${PYTHON_USEDEP}]
	<dev-python/opentelemetry-api-2[${PYTHON_USEDEP}]
	>=dev-python/requests-2.25[${PYTHON_USEDEP}]
	<dev-python/requests-3[${PYTHON_USEDEP}]
	>=dev-python/urllib3-1.26[${PYTHON_USEDEP}]
"

RESTRICT="test"
