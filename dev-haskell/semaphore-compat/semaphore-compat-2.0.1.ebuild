# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CABAL_FEATURES="lib profile haddock hoogle hscolour nocabaldep"
inherit haskell-cabal

DESCRIPTION="Cross-platform abstraction for system semaphores"
HOMEPAGE="https://gitlab.haskell.org/ghc/semaphore-compat"

LICENSE="BSD"
SLOT="0/${PV}"
KEYWORDS="~amd64"

RDEPEND=">=dev-lang/ghc-9.14.2:="
DEPEND="${RDEPEND}"

CABAL_CORE_LIB_GHC_PV="9.14.2"
