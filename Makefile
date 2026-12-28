.PHONY: all
all:
	cargo fmt --all
	cargo run --release -- --debug

.PHONY: install_rust_deps
install_rust_deps:
	sudo apt install -y rustup
	rustup default stable
	cargo install cargo-edit

.PHONY: upgrade
upgrade:
	cargo upgrade --incompatible
	cargo update --verbose

.PHONY: doc
doc:
	$(MAKE) -C book/

.PHONY: publish
publish:
	find . -name fossil-debug.log -delete
	cargo publish

.PHONY: fix
fix:
	RUSTFLAGS="-D unused-code" \
		/home/geraldo/git/geraldolsribeiro/cargo/target/release/cargo fix

.PHONY: test
test:
	/home/geraldo/git/geraldolsribeiro/cargo/target/release/cargo \
		clippy --fix --allow-dirty --allow-staged
	cargo fmt --all
	cargo fmt --all -- --check
	cargo test

.PHONY: vhs
vhs:
	cargo build --release
	$(MAKE) -C vhs
