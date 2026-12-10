# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="TUI Contacts and Calendars"
HOMEPAGE="https://github.com/zackb/yoro"

if [[ ${PV} == *9999* ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/zackb/yoro"
else
	SRC_URI="https://github.com/zackb/yoro/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	SRC_URI+=" https://gitea.com/slash/schplaf-gentoo-overlay-files/raw/tag/${P}/yoro/${P}-deps.tar.xz"
fi

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND=">=dev-lang/go-1.27.3"

DOCS=( README.md DESIGN.md docs/ )

src_compile() {
	MODULE="github.com/zackb/yoro"
	VERSION=`git describe --tags --always`
	COMMIT=`git rev-parse HEAD 2>/dev/null || echo "6c97f2277e5f40c06debf6ee760a3709b460d21f"`
	DATE=`date -u +%Y-%m-%d`
	CGO_ENABLED=0 ego build -ldflags " -s -w \
		-X $MODULE/internal/version.Version=$VERSION \
		-X $MODULE/internal/version.Commit=$COMMIT \
		-X $MODULE/internal/version.Date=$DATE" ./cmd/yoro
}

src_install() {
	dobin yoro
	dodoc -r ${DOCS}
	doman man/yoro.1
}
