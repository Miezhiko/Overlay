# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.92.0"

CRATES="
	adler2@2.0.1
	aes@0.9.4
	aho-corasick@1.1.5
	alloc-no-stdlib@3.0.0
	alloc-stdlib@0.3.0
	android_system_properties@0.1.6
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	anyhow@1.0.105
	arboard@3.7.0
	arc-swap@1.9.5
	async-broadcast@0.7.2
	async-channel@2.5.0
	async-executor@1.14.1
	async-io@2.6.0
	async-lock@3.5.0
	async-process@2.5.0
	async-recursion@1.2.0
	async-signal@0.2.14
	async-task@4.7.1
	async-trait@0.1.92
	atk-sys@0.18.2
	atk@0.18.2
	atomic-waker@1.1.2
	autocfg@1.5.1
	base64@0.21.7
	base64@0.22.1
	base64@0.23.1
	bit-set@0.11.1
	bit-set@0.8.0
	bit-vec@0.10.2
	bit-vec@0.8.0
	bitflags@1.3.2
	bitflags@2.13.2
	block-buffer@0.10.4
	block-buffer@0.12.1
	block-padding@0.4.2
	block2@0.6.2
	blocking@1.7.0
	brotli-decompressor@6.4.0
	brotli@9.1.3
	bs58@0.5.1
	bstr@1.14.0
	bumpalo@3.20.4
	bytemuck@1.25.2
	byteorder-lite@0.1.0
	byteorder@1.5.0
	bytes@1.12.2
	cairo-rs@0.18.5
	cairo-sys-rs@0.18.2
	camino@1.2.6
	cargo-platform@0.1.9
	cargo_metadata@0.19.2
	cargo_toml@1.0.1
	cbc@0.2.1
	cc@1.12.0
	cesu8@1.1.0
	cfb@0.14.0
	cfg-expr@0.15.8
	cfg-expr@0.20.11
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	chrono@0.4.45
	cipher@0.5.2
	clap@4.6.10
	clap_builder@4.6.10
	clap_derive@4.6.9
	clap_lex@1.1.2
	clipboard-win@5.4.3
	cmov@0.5.4
	colorchoice@1.0.5
	combine@4.6.9
	concurrent-queue@2.5.0
	const-oid@0.10.3
	constant_time_eq@0.6.2
	cookie@0.18.3
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	core-graphics-types@0.2.0
	core-graphics@0.25.0
	cpubits@0.1.1
	cpufeatures@0.2.17
	cpufeatures@0.3.1
	crc32fast@1.5.6
	crossbeam-channel@0.5.17
	crossbeam-queue@0.3.14
	crossbeam-utils@0.8.23
	crunchy@0.2.4
	crypto-common@0.1.7
	crypto-common@0.2.2
	cssparser-macros@0.7.1
	cssparser@0.37.0
	cssparser@0.38.0
	csv-core@0.1.13
	csv@1.4.0
	ctor@1.0.14
	ctutils@0.4.8
	darling@0.24.1
	darling_core@0.24.1
	darling_macro@0.24.1
	dbus@0.9.12
	deranged@0.5.9
	derive_more-impl@2.1.1
	derive_more@2.1.1
	digest@0.10.7
	digest@0.11.3
	dirs-sys@0.5.0
	dirs@7.0.0
	dispatch2@0.3.1
	displaydoc@0.2.7
	dlib@0.5.3
	dlopen2@0.8.2
	dlopen2_derive@0.4.3
	dom_query@0.28.0
	dom_query@0.30.0
	downcast-rs@1.2.1
	dpi@0.1.2
	dtoa-short@0.3.5
	dtoa@1.0.11
	dunce@1.0.5
	dyn-clone@1.0.20
	embed-resource@3.0.12
	embed_plist@1.2.2
	endi@1.1.1
	enumflags2@0.7.12
	enumflags2_derive@0.7.12
	equivalent@1.0.3
	erased-serde@0.4.11
	errno@0.3.15
	error-code@3.4.0
	event-listener-strategy@0.5.4
	event-listener@5.4.2
	fallible-iterator@0.3.0
	fallible-streaming-iterator@0.1.9
	fastrand@2.5.0
	fax@0.2.7
	fdeflate@0.3.7
	field-offset@0.3.6
	find-msvc-tools@0.1.16
	fixedbitset@0.5.9
	flate2@1.1.11
	fnv@1.0.7
	foldhash@0.1.5
	foldhash@0.2.0
	foreign-types-macros@0.2.4
	foreign-types-shared@0.3.1
	foreign-types@0.5.0
	form_urlencoded@1.2.3
	fs2@0.4.3
	futures-channel@0.3.34
	futures-core@0.3.34
	futures-executor@0.3.34
	futures-io@0.3.34
	futures-lite@2.6.1
	futures-macro@0.3.34
	futures-sink@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	gdk-pixbuf-sys@0.18.0
	gdk-pixbuf@0.18.5
	gdk-sys@0.18.2
	gdk@0.18.2
	gdkwayland-sys@0.18.2
	gdkx11-sys@0.18.2
	gdkx11@0.18.2
	generic-array@0.14.7
	gethostname@1.1.0
	getrandom@0.2.17
	getrandom@0.3.4
	getrandom@0.4.3
	gio-sys@0.18.1
	gio-sys@0.22.11
	gio@0.18.4
	gio@0.22.11
	glib-macros@0.18.5
	glib-macros@0.22.11
	glib-sys@0.18.1
	glib-sys@0.22.11
	glib@0.18.5
	glib@0.22.11
	glob@0.3.4
	globset@0.4.22
	gobject-sys@0.18.0
	gobject-sys@0.22.9
	gtk-sys@0.18.2
	gtk3-macros@0.18.2
	gtk@0.18.2
	half@2.7.1
	hashbrown@0.12.3
	hashbrown@0.15.5
	hashbrown@0.17.2
	hashlink@0.12.2
	heck@0.4.1
	heck@0.5.0
	hermit-abi@0.5.3
	hex@0.4.3
	hkdf@0.13.0
	hmac@0.13.0
	html5ever@0.39.0
	html5ever@0.40.1
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.5.0
	httparse@1.10.1
	hybrid-array@0.4.15
	hyper-rustls@0.27.10
	hyper-util@0.1.21
	hyper@1.13.0
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	ico@0.6.0
	icu_casemap@2.3.0
	icu_casemap_data@2.3.0
	icu_collections@2.3.0
	icu_locale_core@2.4.0
	icu_normalizer@2.3.0
	icu_normalizer_data@2.3.0
	icu_properties@2.3.0
	icu_properties_data@2.3.0
	icu_provider@2.4.0
	ident_case@1.0.1
	idna@1.1.0
	idna_adapter@1.2.2
	image@0.25.10
	indexmap@1.9.3
	indexmap@2.14.2
	infer@0.22.0
	inout@0.2.6
	ipnet@2.12.2
	is-docker@0.2.0
	is-wsl@0.4.0
	is_terminal_polyfill@1.70.2
	itoa@1.0.19
	javascriptcore-rs-sys@1.1.1
	javascriptcore-rs@1.1.2
	jiff-core@0.1.8
	jiff-core@1.0.2
	jiff-static@0.2.46
	jiff-static@1.0.3
	jiff-tzdb-platform@0.1.3
	jiff-tzdb-platform@1.0.0
	jiff-tzdb@0.1.10
	jiff-tzdb@1.0.0
	jiff@0.2.46
	jiff@1.0.3
	jni-sys-macros@0.4.1
	jni-sys@0.3.1
	jni-sys@0.4.1
	jni@0.21.1
	js-sys@0.3.107
	json-patch@4.2.0
	jsonptr@0.7.1
	keyboard-types@0.8.3
	ksni@0.3.8
	libappindicator-sys@0.9.0
	libappindicator@0.9.0
	libc@0.2.191
	libdbus-sys@0.2.7
	libloading@0.7.4
	libloading@0.8.9
	libredox@0.1.25
	libsqlite3-sys@0.40.0
	link-section@0.19.4
	linux-raw-sys@0.12.1
	litemap@0.8.3
	lock_api@0.4.14
	log@0.4.35
	lru-slab@0.1.3
	mac-notification-sys@0.6.15
	markup5ever@0.39.0
	markup5ever@0.40.0
	memchr@2.8.3
	memoffset@0.9.1
	mime@0.3.18
	mime_guess@2.0.5
	miniz_oxide@0.8.9
	miniz_oxide@0.9.1
	mio@1.2.5
	moxcms@0.8.1
	muda@0.20.0
	ndk-context@0.1.1
	ndk-sys@0.6.0+11769913
	ndk@0.9.0
	new_debug_unreachable@1.0.6
	nix@0.32.0
	nom@8.0.0
	notify-rust@4.19.0
	num-bigint@0.4.8
	num-complex@0.4.6
	num-conv@0.2.2
	num-integer@0.1.47
	num-iter@0.1.46
	num-rational@0.4.2
	num-traits@0.2.19
	num@0.4.3
	num_enum@0.7.6
	num_enum_derive@0.7.6
	objc2-app-kit@0.3.2
	objc2-cloud-kit@0.3.2
	objc2-core-data@0.3.2
	objc2-core-foundation@0.3.2
	objc2-core-graphics@0.3.2
	objc2-core-image@0.3.2
	objc2-core-location@0.3.2
	objc2-core-text@0.3.2
	objc2-encode@4.1.0
	objc2-exception-helper@0.1.1
	objc2-foundation@0.3.2
	objc2-io-surface@0.3.2
	objc2-quartz-core@0.3.2
	objc2-ui-kit@0.3.2
	objc2-uniform-type-identifiers@0.3.2
	objc2-user-notifications@0.3.2
	objc2-web-kit@0.3.2
	objc2@0.6.5
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	open@5.4.5
	option-ext@0.2.0
	ordered-stream@0.2.0
	os_pipe@1.2.3
	pango-sys@0.18.0
	pango@0.18.3
	parking@2.2.1
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	pastey@0.2.3
	percent-encoding@2.3.2
	petgraph@0.8.3
	phf@0.13.1
	phf@0.14.0
	phf_codegen@0.13.1
	phf_codegen@0.14.0
	phf_generator@0.13.1
	phf_generator@0.14.0
	phf_macros@0.13.1
	phf_macros@0.14.0
	phf_shared@0.13.1
	phf_shared@0.14.0
	pin-project-lite@0.2.18
	piper@0.2.5
	pkg-config@0.3.34
	plist@1.10.5
	png@0.18.1
	polling@3.11.0
	pollster@1.0.3
	portable-atomic-util@0.2.8
	portable-atomic@1.15.0
	potential_utf@0.1.6
	powerfmt@0.2.1
	precomputed-hash@0.1.1
	proc-macro-crate@1.3.1
	proc-macro-crate@2.0.2
	proc-macro-crate@3.5.0
	proc-macro-error-attr@1.0.4
	proc-macro-error@1.0.4
	proc-macro2@1.0.107
	pxfm@0.1.30
	quick-error@2.0.1
	quick-xml@0.41.0
	quick-xml@0.42.0
	quinn-proto@0.11.19
	quinn-udp@0.5.16
	quinn@0.11.12
	quote@1.0.47
	r-efi@5.3.0
	r-efi@6.0.0
	rand@0.10.4
	rand_core@0.10.1
	rand_pcg@0.10.3
	raw-window-handle@0.6.2
	redox_syscall@0.5.18
	redox_users@0.5.3
	ref-cast-impl@1.0.27
	ref-cast@1.0.27
	regex-automata@0.4.19
	regex-syntax@0.8.12
	regex@1.13.2
	reqwest@0.12.28
	reqwest@0.13.5
	rfd@0.18.0
	ring@0.17.14
	rsqlite-vfs@0.2.0
	rusqlite@0.43.0
	rustc-hash@2.1.3
	rustc_version@0.4.1
	rustix@1.1.6
	rustls-pki-types@1.16.0
	rustls-webpki@0.103.17
	rustls@0.23.46
	rustversion@1.0.23
	ryu@1.0.23
	same-file@1.0.6
	schemars@0.8.22
	schemars@0.9.0
	schemars@1.2.3
	schemars_derive@0.8.22
	scoped-tls@1.0.1
	scopeguard@1.2.0
	secret-service@6.0.0
	selectors@0.38.0
	selectors@0.41.0
	semver@1.0.28
	serde-untagged@0.1.9
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	serde_derive_internals@0.29.1
	serde_json@1.0.154
	serde_repr@0.1.21
	serde_spanned@0.6.9
	serde_spanned@1.1.3
	serde_urlencoded@0.7.1
	serde_with@3.25.0
	serde_with_macros@3.25.0
	serialize-to-javascript-impl@0.1.2
	serialize-to-javascript@0.1.2
	servo_arc@0.4.3
	servo_arc@0.5.0
	sha2@0.10.9
	sha2@0.11.2
	shlex@2.0.1
	signal-hook-registry@1.4.8
	signal-hook@0.4.6
	simd-adler32@0.3.10
	siphasher@1.0.4
	slab@0.4.12
	smallvec@1.16.6
	socket2@0.6.5
	softbuffer@0.4.8
	soup3-sys@0.5.0
	soup3@0.5.0
	sqlite-wasm-rs@0.6.3
	stable_deref_trait@1.2.1
	static_vcruntime@3.0.0
	string_cache@0.11.0
	string_cache@0.9.0
	string_cache_codegen@0.11.2
	string_cache_codegen@0.6.1
	strsim@0.11.1
	subtle@2.6.1
	swift-rs@1.0.9
	syn@1.0.109
	syn@2.0.119
	syn@3.0.10
	sync_wrapper@1.0.2
	synstructure@0.14.0
	system-deps@6.2.2
	system-deps@9.0.1
	tao-macros@0.1.4
	tao@0.37.3
	target-lexicon@0.12.16
	target-lexicon@0.13.5
	tauri-build@2.7.6
	tauri-codegen@2.7.6
	tauri-macros@2.7.6
	tauri-plugin-clipboard-manager@2.5.0
	tauri-plugin-notification@2.8.1
	tauri-plugin-single-instance@2.5.5
	tauri-plugin@2.7.4
	tauri-runtime-wry@2.12.5
	tauri-runtime@2.12.4
	tauri-utils@2.10.4
	tauri-winres@0.3.7
	tauri-winrt-notification@0.8.1
	tauri@2.12.7
	tempfile@3.27.0
	tendril@0.5.1
	thiserror-impl@1.0.69
	thiserror-impl@2.0.21
	thiserror@1.0.69
	thiserror@2.0.21
	tiff@0.11.3
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tinystr@0.8.5
	tinyvec@1.13.3
	tokio-macros@2.7.2
	tokio-rustls@0.26.6
	tokio-util@0.7.20
	tokio@1.54.1
	toml@0.8.2
	toml@1.2.3+spec-1.1.0
	toml_datetime@0.6.3
	toml_datetime@1.1.3+spec-1.1.0
	toml_edit@0.19.15
	toml_edit@0.20.2
	toml_edit@0.25.21+spec-1.1.0
	toml_parser@1.1.7+spec-1.1.0
	toml_writer@1.2.0+spec-1.1.0
	tower-http@0.6.11
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing@0.1.44
	tray-icon@0.25.1
	tree_magic_mini@3.2.2
	try-lock@0.2.5
	typed-path@0.13.0
	typeid@1.0.3
	typenum@1.20.1
	uds_windows@1.2.1
	unicase@2.10.0
	unicode-ident@1.0.27
	unicode-segmentation@1.13.3
	untrusted@0.9.0
	url@2.5.9
	urlpattern@0.6.0
	utf8_iter@1.1.0
	utf8parse@0.2.2
	utf_types@1.0.0
	uuid@1.29.3
	vcpkg@0.2.15
	version-compare@0.2.1
	version_check@0.9.5
	vswhom-sys@0.1.3
	vswhom@0.1.0
	walkdir@2.5.1
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasip2@1.0.4+wasi-0.2.12
	wasm-bindgen-futures@0.4.80
	wasm-bindgen-macro-support@0.2.130
	wasm-bindgen-macro@0.2.130
	wasm-bindgen-shared@0.2.130
	wasm-bindgen@0.2.130
	wasm-streams@0.5.0
	wayland-backend@0.3.17
	wayland-client@0.31.15
	wayland-protocols-wlr@0.3.12
	wayland-protocols@0.32.13
	wayland-scanner@0.31.11
	wayland-sys@0.31.11
	web-sys@0.3.107
	web-time@1.1.0
	web_atoms@0.2.6
	web_atoms@0.3.0
	webkit2gtk-sys@2.0.2
	webkit2gtk@2.0.2
	webpki-roots@1.0.12
	webview2-com-macros@0.8.1
	webview2-com-sys@0.39.1
	webview2-com@0.39.1
	weezl@0.1.12
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-util@0.1.11
	winapi-x86_64-pc-windows-gnu@0.4.0
	winapi@0.3.9
	window-vibrancy@0.8.1
	windows-collections@0.3.2
	windows-core@0.62.2
	windows-future@0.3.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.2.1
	windows-numerics@0.3.1
	windows-result@0.4.1
	windows-strings@0.5.1
	windows-sys@0.45.0
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.42.2
	windows-targets@0.52.6
	windows-threading@0.2.1
	windows-version@0.1.7
	windows@0.62.2
	windows_aarch64_gnullvm@0.42.2
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.42.2
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.42.2
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.42.2
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.42.2
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.42.2
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.42.2
	windows_x86_64_msvc@0.52.6
	winnow@0.5.40
	winnow@1.0.5
	winreg@0.56.0
	wit-bindgen@0.57.1
	wl-clipboard-rs@0.9.5
	writeable@0.6.4
	wry@0.57.4
	x11-dl@2.21.0
	x11@2.21.0
	x11rb-protocol@0.13.2
	x11rb@0.13.2
	yoke-derive@0.8.4
	yoke@0.8.4
	zbus@5.19.0
	zbus@6.5.0
	zbus_macros@5.19.0
	zbus_macros@6.5.0
	zbus_names@4.3.5
	zbus_utils@6.1.0
	zcheapstr@1.4.0
	zerocopy-derive@0.8.66
	zerocopy@0.8.66
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.2
	zeroize_derive@1.5.0
	zerotrie@0.2.5
	zerovec-derive@0.11.7
	zerovec@0.11.9
	zip@9.8.2
	zlib-rs@0.6.9
	zmij@1.0.23
	zopfli@0.8.4
	zruntime@0.2.4
	zune-core@0.5.3
	zune-jpeg@0.5.15
	zvariant@5.15.1
	zvariant_derive@5.15.1
	zvariant_utils@4.2.0
"

inherit cargo desktop xdg

DESCRIPTION="Desktop interface for the ClamAV antivirus scanner"
HOMEPAGE="https://github.com/linx-systems/clamui https://clamui.com"
SRC_URI="
	https://github.com/linx-systems/clamui/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
	https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-8.1.3.tgz
		-> ${P}-@babel-helper-string-parser-8.1.3.tgz
	https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-8.0.6.tgz
		-> ${P}-@babel-helper-validator-identifier-8.0.6.tgz
	https://registry.npmjs.org/@babel/parser/-/parser-8.1.3.tgz
		-> ${P}-@babel-parser-8.1.3.tgz
	https://registry.npmjs.org/@babel/types/-/types-8.1.3.tgz
		-> ${P}-@babel-types-8.1.3.tgz
	https://registry.npmjs.org/@oxc-project/types/-/types-0.160.0.tgz
		-> ${P}-@oxc-project-types-0.160.0.tgz
	https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.3.4.tgz
		-> ${P}-@rolldown-binding-android-arm-eabi-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.3.4.tgz
		-> ${P}-@rolldown-binding-android-arm64-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.3.4.tgz
		-> ${P}-@rolldown-binding-darwin-arm64-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.3.4.tgz
		-> ${P}-@rolldown-binding-darwin-x64-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.3.4.tgz
		-> ${P}-@rolldown-binding-freebsd-x64-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.3.4.tgz
		-> ${P}-@rolldown-binding-linux-arm-gnueabihf-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.3.4.tgz
		-> ${P}-@rolldown-binding-linux-arm64-gnu-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.3.4.tgz
		-> ${P}-@rolldown-binding-linux-arm64-musl-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.3.4.tgz
		-> ${P}-@rolldown-binding-linux-ppc64-gnu-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.3.4.tgz
		-> ${P}-@rolldown-binding-linux-s390x-gnu-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.3.4.tgz
		-> ${P}-@rolldown-binding-linux-x64-gnu-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.3.4.tgz
		-> ${P}-@rolldown-binding-linux-x64-musl-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.3.4.tgz
		-> ${P}-@rolldown-binding-openharmony-arm64-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-wasm32-wasi/-/binding-wasm32-wasi-1.3.4.tgz
		-> ${P}-@rolldown-binding-wasm32-wasi-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.3.4.tgz
		-> ${P}-@rolldown-binding-win32-arm64-msvc-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.3.4.tgz
		-> ${P}-@rolldown-binding-win32-x64-msvc-1.3.4.tgz
	https://registry.npmjs.org/@rolldown/pluginutils/-/pluginutils-1.0.1.tgz
		-> ${P}-@rolldown-pluginutils-1.0.1.tgz
	https://registry.npmjs.org/@tauri-apps/api/-/api-2.12.5.tgz
		-> ${P}-@tauri-apps-api-2.12.5.tgz
	https://registry.npmjs.org/@tauri-apps/cli-darwin-arm64/-/cli-darwin-arm64-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-darwin-arm64-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-darwin-x64/-/cli-darwin-x64-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-darwin-x64-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-arm-gnueabihf/-/cli-linux-arm-gnueabihf-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-linux-arm-gnueabihf-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-arm64-gnu/-/cli-linux-arm64-gnu-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-linux-arm64-gnu-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-arm64-musl/-/cli-linux-arm64-musl-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-linux-arm64-musl-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-riscv64-gnu/-/cli-linux-riscv64-gnu-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-linux-riscv64-gnu-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-x64-gnu/-/cli-linux-x64-gnu-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-linux-x64-gnu-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-linux-x64-musl/-/cli-linux-x64-musl-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-linux-x64-musl-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-win32-arm64-msvc/-/cli-win32-arm64-msvc-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-win32-arm64-msvc-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-win32-ia32-msvc/-/cli-win32-ia32-msvc-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-win32-ia32-msvc-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli-win32-x64-msvc/-/cli-win32-x64-msvc-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-win32-x64-msvc-2.12.6.tgz
	https://registry.npmjs.org/@tauri-apps/cli/-/cli-2.12.6.tgz
		-> ${P}-@tauri-apps-cli-2.12.6.tgz
	https://registry.npmjs.org/@types/react-dom/-/react-dom-19.3.0.tgz
		-> ${P}-@types-react-dom-19.3.0.tgz
	https://registry.npmjs.org/@types/react/-/react-19.3.3.tgz
		-> ${P}-@types-react-19.3.3.tgz
	https://registry.npmjs.org/@typescript/typescript-aix-ppc64/-/typescript-aix-ppc64-7.0.2.tgz
		-> ${P}-@typescript-typescript-aix-ppc64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-darwin-arm64/-/typescript-darwin-arm64-7.0.2.tgz
		-> ${P}-@typescript-typescript-darwin-arm64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-darwin-x64/-/typescript-darwin-x64-7.0.2.tgz
		-> ${P}-@typescript-typescript-darwin-x64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-freebsd-arm64/-/typescript-freebsd-arm64-7.0.2.tgz
		-> ${P}-@typescript-typescript-freebsd-arm64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-freebsd-x64/-/typescript-freebsd-x64-7.0.2.tgz
		-> ${P}-@typescript-typescript-freebsd-x64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-arm/-/typescript-linux-arm-7.0.2.tgz
		-> ${P}-@typescript-typescript-linux-arm-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-arm64/-/typescript-linux-arm64-7.0.2.tgz
		-> ${P}-@typescript-typescript-linux-arm64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-loong64/-/typescript-linux-loong64-7.0.2.tgz
		-> ${P}-@typescript-typescript-linux-loong64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-mips64el/-/typescript-linux-mips64el-7.0.2.tgz
		-> ${P}-@typescript-typescript-linux-mips64el-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-ppc64/-/typescript-linux-ppc64-7.0.2.tgz
		-> ${P}-@typescript-typescript-linux-ppc64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-riscv64/-/typescript-linux-riscv64-7.0.2.tgz
		-> ${P}-@typescript-typescript-linux-riscv64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-s390x/-/typescript-linux-s390x-7.0.2.tgz
		-> ${P}-@typescript-typescript-linux-s390x-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-linux-x64/-/typescript-linux-x64-7.0.2.tgz
		-> ${P}-@typescript-typescript-linux-x64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-netbsd-arm64/-/typescript-netbsd-arm64-7.0.2.tgz
		-> ${P}-@typescript-typescript-netbsd-arm64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-netbsd-x64/-/typescript-netbsd-x64-7.0.2.tgz
		-> ${P}-@typescript-typescript-netbsd-x64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-openbsd-arm64/-/typescript-openbsd-arm64-7.0.2.tgz
		-> ${P}-@typescript-typescript-openbsd-arm64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-openbsd-x64/-/typescript-openbsd-x64-7.0.2.tgz
		-> ${P}-@typescript-typescript-openbsd-x64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-sunos-x64/-/typescript-sunos-x64-7.0.2.tgz
		-> ${P}-@typescript-typescript-sunos-x64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-win32-arm64/-/typescript-win32-arm64-7.0.2.tgz
		-> ${P}-@typescript-typescript-win32-arm64-7.0.2.tgz
	https://registry.npmjs.org/@typescript/typescript-win32-x64/-/typescript-win32-x64-7.0.2.tgz
		-> ${P}-@typescript-typescript-win32-x64-7.0.2.tgz
	https://registry.npmjs.org/@vitejs/plugin-react/-/plugin-react-6.3.0.tgz
		-> ${P}-@vitejs-plugin-react-6.3.0.tgz
	https://registry.npmjs.org/csstype/-/csstype-3.2.3.tgz
		-> ${P}-csstype-3.2.3.tgz
	https://registry.npmjs.org/detect-libc/-/detect-libc-2.1.2.tgz
		-> ${P}-detect-libc-2.1.2.tgz
	https://registry.npmjs.org/fdir/-/fdir-6.5.0.tgz
		-> ${P}-fdir-6.5.0.tgz
	https://registry.npmjs.org/fsevents/-/fsevents-2.3.3.tgz
		-> ${P}-fsevents-2.3.3.tgz
	https://registry.npmjs.org/lightningcss-android-arm64/-/lightningcss-android-arm64-1.33.0.tgz
		-> ${P}-lightningcss-android-arm64-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-darwin-arm64/-/lightningcss-darwin-arm64-1.33.0.tgz
		-> ${P}-lightningcss-darwin-arm64-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-darwin-x64/-/lightningcss-darwin-x64-1.33.0.tgz
		-> ${P}-lightningcss-darwin-x64-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-freebsd-x64/-/lightningcss-freebsd-x64-1.33.0.tgz
		-> ${P}-lightningcss-freebsd-x64-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-arm-gnueabihf/-/lightningcss-linux-arm-gnueabihf-1.33.0.tgz
		-> ${P}-lightningcss-linux-arm-gnueabihf-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-arm64-gnu/-/lightningcss-linux-arm64-gnu-1.33.0.tgz
		-> ${P}-lightningcss-linux-arm64-gnu-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-arm64-musl/-/lightningcss-linux-arm64-musl-1.33.0.tgz
		-> ${P}-lightningcss-linux-arm64-musl-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-x64-gnu/-/lightningcss-linux-x64-gnu-1.33.0.tgz
		-> ${P}-lightningcss-linux-x64-gnu-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-linux-x64-musl/-/lightningcss-linux-x64-musl-1.33.0.tgz
		-> ${P}-lightningcss-linux-x64-musl-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-win32-arm64-msvc/-/lightningcss-win32-arm64-msvc-1.33.0.tgz
		-> ${P}-lightningcss-win32-arm64-msvc-1.33.0.tgz
	https://registry.npmjs.org/lightningcss-win32-x64-msvc/-/lightningcss-win32-x64-msvc-1.33.0.tgz
		-> ${P}-lightningcss-win32-x64-msvc-1.33.0.tgz
	https://registry.npmjs.org/lightningcss/-/lightningcss-1.33.0.tgz
		-> ${P}-lightningcss-1.33.0.tgz
	https://registry.npmjs.org/nanoid/-/nanoid-3.3.20.tgz
		-> ${P}-nanoid-3.3.20.tgz
	https://registry.npmjs.org/napi-windows-process-start-time/-/napi-windows-process-start-time-0.1.0.tgz
		-> ${P}-napi-windows-process-start-time-0.1.0.tgz
	https://registry.npmjs.org/picocolors/-/picocolors-1.1.1.tgz
		-> ${P}-picocolors-1.1.1.tgz
	https://registry.npmjs.org/picomatch/-/picomatch-4.0.7.tgz
		-> ${P}-picomatch-4.0.7.tgz
	https://registry.npmjs.org/postcss/-/postcss-8.5.34.tgz
		-> ${P}-postcss-8.5.34.tgz
	https://registry.npmjs.org/react-dom/-/react-dom-19.3.1.tgz
		-> ${P}-react-dom-19.3.1.tgz
	https://registry.npmjs.org/react/-/react-19.3.1.tgz
		-> ${P}-react-19.3.1.tgz
	https://registry.npmjs.org/rolldown/-/rolldown-1.3.4.tgz
		-> ${P}-rolldown-1.3.4.tgz
	https://registry.npmjs.org/scheduler/-/scheduler-0.28.0.tgz
		-> ${P}-scheduler-0.28.0.tgz
	https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.4.tgz
		-> ${P}-source-map-js-1.2.4.tgz
	https://registry.npmjs.org/tinyglobby/-/tinyglobby-0.2.17.tgz
		-> ${P}-tinyglobby-0.2.17.tgz
	https://registry.npmjs.org/typescript/-/typescript-7.0.2.tgz
		-> ${P}-typescript-7.0.2.tgz
	https://registry.npmjs.org/vite/-/vite-8.4.0.tgz
		-> ${P}-vite-8.4.0.tgz
"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD Boost-1.0
	CDLA-Permissive-2.0 ISC MIT MPL-2.0 Unicode-3.0 Unlicense ZLIB
"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

DEPEND="
	>=dev-libs/glib-2.74:2
	>=net-libs/webkit-gtk-2.48.5:4.1
	>=x11-libs/gtk+-3.24:3
	>=gnome-base/librsvg-2.40:2
	>=dev-libs/openssl-3.0:0
"
RDEPEND="${DEPEND}
	>=app-antivirus/clamav-0.103
	>=sys-auth/polkit-0.100
"
# cargo.eclass supplies Rust dependencies, allowing rust or rust-bin.
BDEPEND="
	>=net-libs/nodejs-24
	sys-apps/yarn:0
	virtual/pkgconfig
"

src_unpack() {
	unpack "${P}.tar.gz"
	cargo_crate_unpack
	cargo_gen_config
}

src_prepare() {
	default

	local mirror="${WORKDIR}/yarn-mirror" archive
	mkdir -p "${mirror}" || die
	for archive in ${A}; do
		[[ ${archive} == ${P}-*.tgz ]] || continue
		ln -s "${DISTDIR}/${archive}" "${mirror}/${archive#${P}-}" || die
	done

	# Use the same locked, offline Yarn mirror as upstream's Flatpak build.
	cat > desktop/.yarnrc <<-EOF || die
		yarn-offline-mirror "${mirror}"
		yarn-offline-mirror-pruning false
		cache-folder "${T}/yarn-cache"
		disable-self-update-check true
	EOF
}

src_configure() {
	cargo_src_configure --locked --workspace --bins
}

src_compile() {
	pushd desktop >/dev/null || die
	yarn install --offline --frozen-lockfile --ignore-scripts --non-interactive \
		|| die "Failed to install frontend dependencies"
	yarn run check || die "Frontend type check failed"
	./node_modules/.bin/vite build || die "Failed to build frontend"
	popd >/dev/null || die

	cargo_src_compile
}

src_install() {
	local target_dir=$(cargo_target_dir)
	dobin "${target_dir}"/clamui \
		"${target_dir}"/clamui-cli \
		"${target_dir}"/clamui-scheduled-scan \
		"${target_dir}"/clamui-apply-preferences

	doicon -s scalable icons/io.github.linx_systems.ClamUI.svg
	domenu data/io.github.linx_systems.ClamUI.desktop

	# These are Dolphin context-menu services, not application launchers.
	insinto /usr/share/kio/servicemenus
	doins data/io.github.linx_systems.ClamUI.service.desktop \
		data/io.github.linx_systems.ClamUI-virustotal.desktop

	insinto /usr/share/metainfo
	doins data/io.github.linx_systems.ClamUI.metainfo.xml

	insinto /usr/share/polkit-1/actions
	doins data/io.github.linx_systems.ClamUI.policy

	local DOCS=( README.md CHANGELOG.md LICENSE )
	einstalldocs
}
