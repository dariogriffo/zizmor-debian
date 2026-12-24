![GitHub Downloads (all assets, all releases)](https://img.shields.io/github/downloads/dariogriffo/zizmor-debian/total)
![GitHub Downloads (all assets, latest release)](https://img.shields.io/github/downloads/dariogriffo/zizmor-debian/latest/total)
![GitHub Release](https://img.shields.io/github/v/release/dariogriffo/zizmor-debian)
![GitHub Release Date](https://img.shields.io/github/release-date/dariogriffo/zizmor-debian)

<h1>
   <p align="center">
     <a href="https://docs.zizmor.sh/"><img src="https://github.com/dariogriffo/zizmor-debian/blob/main/zizmor-logo.svg" alt="zizmor Logo" width="160" style="margin-right: 20px"></a>
     <a href="https://www.debian.org/"><img src="https://github.com/dariogriffo/zizmor-debian/blob/main/debian-logo.png" alt="Debian Logo" width="104" style="margin-left: 20px"></a>
     <br>zizmor for Debian
   </p>
</h1>
<p align="center">
 zizmor is a static analysis tool for GitHub Actions: it finds template injection, dangerous triggers, unpinned actions and other security problems in your workflows.
</p>

# zizmor for Debian

This repository contains build scripts to produce the _unofficial_ Debian packages
(.deb) for [zizmor](https://github.com/zizmorcore/zizmor/) hosted at [deb.griffo.io](https://deb.griffo.io)

Currently supported distros are:
- Debian Bookworm (v12), Trixie (v13), Forky (v14), Sid
- Ubuntu Jammy (22.04), Noble (24.04), Questing (25.10), Resolute (26.04), Stonking (26.10)

Supported architectures:
- amd64 (x86_64) - All distributions
- arm64 (aarch64) - All distributions

Upstream publishes no i386, armel, armhf or riscv64 Linux binaries, so those
architectures are not available.

The binaries are upstream's own glibc builds, repackaged unchanged (each
download is checked against the sha256 digest GitHub records for the release
asset). They only need `libc6` and `libgcc-s1`: both arches need glibc 2.34,
so they run on every supported distribution. Bash, zsh and fish completions
are generated from the binary and included.

> ℹ️ **Network use.** Without a GitHub token zizmor runs offline and never
> touches the network. If `GH_TOKEN`, `GITHUB_TOKEN` or `ZIZMOR_GITHUB_TOKEN`
> is set (or `--gh-token` is given), it also runs online audits that query the
> GitHub API and can audit remote `user/repo` slugs. Pass `--offline` (or set
> `ZIZMOR_OFFLINE=true`) to keep it offline even with a token in your
> environment. Online mode needs `ca-certificates` (a Recommends). zizmor
> collects no telemetry and never upgrades itself: updates come through apt.

This is an unofficial community project to provide a package that's easy to
install on Debian. If you're looking for the zizmor source code, see
[zizmor](https://github.com/zizmorcore/zizmor/).

## Install/Update

📖 **Step-by-step install guide:** [Debian](https://deb.griffo.io/install-latest-zizmor-in-debian.html) · [Ubuntu](https://deb.griffo.io/install-latest-zizmor-in-ubuntu.html)

### The Debian way

> ⚠️ **apt access requires a yearly subscription**
> ([deb.griffo.io](https://deb.griffo.io)). To use this tool for free, download
> the .deb from the [Releases](https://github.com/dariogriffo/zizmor-debian/releases) page
> and install it manually (see below).

```sh
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://deb.griffo.io/EA0F721D231FDD3A0A17B9AC7808B4DD62C41256.asc | sudo gpg --dearmor --yes -o /etc/apt/keyrings/deb.griffo.io.gpg
echo "deb [signed-by=/etc/apt/keyrings/deb.griffo.io.gpg] https://deb.griffo.io/apt $(lsb_release -sc 2>/dev/null) main" | sudo tee /etc/apt/sources.list.d/deb.griffo.io.list
sudo apt update
sudo apt install -y zizmor
```

### Manual Installation

1. Download the .deb package for your architecture from
   the [Releases](https://github.com/dariogriffo/zizmor-debian/releases) page.
2. Install the downloaded .deb package.

```sh
sudo apt install ./<filename>.deb
```
## Updating

To update to a new version, just follow any of the installation methods above. There's no need to uninstall the old version; it will be updated correctly.

## Building

### Build for single architecture
```sh
./build.sh <zizmor_version> <build_version> <architecture>
# Example: ./build.sh 1.33.1 1 arm64
```

### Build for all architectures
```sh
./build.sh <zizmor_version> <build_version> all
# Example: ./build.sh 1.33.1 1 all
```

## Roadmap

- [x] Produce a .deb package on GitHub Releases
- [x] Set up a debian mirror for easier updates
- [x] Multi-architecture support (amd64, arm64)

## Disclaimer

- This repo is not open for issues related to zizmor. This repo is only for _unofficial_ Debian packaging.
