<div align="center" id="header">

<h1>php-io-extensions/homebrew-tap</h1>

<h3>The php-io-extensions as Homebrew bottles for macOS</h3>

[![Releases](https://img.shields.io/badge/macOS-15_Sequoia_|_26_Tahoe-000000?style=flat-square&logo=apple&logoColor=white)](releases)
[![CPUs](https://img.shields.io/badge/CPUs-Apple_silicon-blue?style=flat-square)](#what-is-published)
[![PHP](https://img.shields.io/badge/PHP-8.4_|_8.5_|_8.6-777bb4?style=flat-square&logo=php&logoColor=white)](php-series)
[![Extensions](https://img.shields.io/badge/extensions-22_published-2ea44f?style=flat-square)](#what-is-published)
</div>

Every php-io-extension is a C extension. [PIE](https://github.com/php/pie) installs one by compiling it on the machine it will run on, which means a compiler, the PHP headers and the library's development files on every machine, and another build for every update.

This tap does that work once, ahead of time. Each extension is compiled for every supported macOS release and PHP, packed into a bottle, installed again from that bottle, and put through its own test suite there. What passes is published, so a Mac needs one line:

```bash
brew install php-io-extensions/tap/php8.4-[extension]
```

The module arrives built, with its `.ini` in place and enabled, and `brew upgrade` brings new versions.

It is the macOS counterpart of [php-io-extensions/apt](https://github.com/php-io-extensions/apt), which does the same for Debian and Ubuntu. A package has the same name in both.

## What is published

| Extension | Version | Formulae | What it is | Used for |
|---|---|---|---|---|
| [kqueue](https://github.com/php-io-extensions/kqueue) | 0.12.0 | `php8.x-kqueue`, `php8.x-zts-kqueue` | `kqueue(2)` bound 1:1: `kqueue()`, `kevent()`, `kevent64()`, `EV_SET()`, `EV_SET64()` | Event loops |
| [multicurl](https://github.com/php-io-extensions/multicurl) | 0.12.0 | `php8.x-multicurl`, `php8.x-zts-multicurl` | libcurl's multi socket API bound 1:1 into PHP on top of ext-curl handles | Networking, event loops |
| [posi](https://github.com/php-io-extensions/posi) | 0.12.0 | `php8.x-posi`, `php8.x-zts-posi` | POSIX descriptors, paths, processes and termios, with native buffers for `ioctl()` structs | System, hardware |
| [ftdi](https://github.com/php-io-extensions/ftdi) | 0.12.0 | `php8.x-ftdi`, `php8.x-zts-ftdi` | libftdi1 bound into PHP: FTDI USB devices, MPSSE, async transfers and EEPROM. Installs `libftdi` and `libusb` with it | Hardware |
| [glslang](https://github.com/php-io-extensions/glslang) | 0.12.0 | `php8.x-glslang`, `php8.x-zts-glslang` | glslang's C API bound 1:1: GLSL and HLSL compiled to SPIR-V. Installs `glslang` with it | Shaders, GPU |
| [blend2d](https://github.com/php-io-extensions/blend2d) | 0.12.1 | `php8.x-blend2d`, `php8.x-zts-blend2d` | Blend2D 0.22.0's C API bound 1:1: a 2D vector engine with JIT-compiled pipelines, text, image codecs and multi-threaded rendering. The library is compiled in | 2D graphics |
| [appkit](https://github.com/php-io-extensions/appkit) | 0.12.1 | `php8.x-appkit`, `php8.x-zts-appkit` | AppKit and the CoreFoundation run loop it runs on, bound 1:1 as classes named after their native counterparts | UI, windowing |
| [avkit](https://github.com/php-io-extensions/avkit) | 0.12.0 | `php8.x-avkit`, `php8.x-zts-avkit` | AVFoundation, AVFAudio, AVKit, CoreMedia and CoreVideo bindings for playback, decoding and audio processing. macOS supplies the frameworks | Audio, video |
| [metal](https://github.com/php-io-extensions/metal) | 0.12.0 | `php8.x-metal`, `php8.x-zts-metal` | Metal and `CAMetalLayer` bound 1:1, as classes named after their native counterparts | GPU, 3D graphics |
| [freetype](https://github.com/php-io-extensions/freetype) | 0.12.0 | `php8.x-freetype`, `php8.x-zts-freetype` | FreeType 2 bound 1:1: faces, sizes, SFNT tables, glyph loading and rendering. Installs `freetype` with it | Fonts and text |
| [fontconfig](https://github.com/php-io-extensions/fontconfig) | 0.12.1 | `php8.x-fontconfig`, `php8.x-zts-fontconfig` | fontconfig bound 1:1: configuration, patterns, matching, sorting, listing, charsets, langsets and caches, and the fcfreetype calls when ext-freetype is loaded. Installs `fontconfig` with it | Fonts and text |
| [pixman](https://github.com/php-io-extensions/pixman) | 0.12.0 | `php8.x-pixman`, `php8.x-zts-pixman` | pixman (0.42.2 or newer) bound 1:1, the pixel-manipulation library under cairo. Installs `pixman` with it | 2D graphics |
| [lvgl](https://github.com/php-io-extensions/lvgl) | 0.12.0 | `php8.x-lvgl`, `php8.x-zts-lvgl` | LVGL 9.6.0 bound 1:1: displays with caller-owned buffers, the software renderer's draw calls, vector graphics and the canvas widget. The library is compiled in; installs `freetype`, `jpeg-turbo` and `libpng` with it | UI, 2D graphics |
| [cairo](https://github.com/php-io-extensions/cairo) | 0.12.0 | `php8.x-cairo`, `php8.x-zts-cairo` | cairo (1.18.0 or newer) bound 1:1. Installs `cairo`, `freetype` and `libpng` with it | 2D graphics |
| [glfw](https://github.com/php-io-extensions/glfw) | 0.12.0 | `php8.x-glfw`, `php8.x-zts-glfw` | GLFW 3.4 bound 1:1: monitors, windows, hints, callbacks, events, contexts, Vulkan surfaces and native handles. Installs `glfw` with it | Windowing, input |
| [spirv-cross](https://github.com/php-io-extensions/spirv-cross) | 0.12.0 | `php8.x-spirv-cross`, `php8.x-zts-spirv-cross` | SPIRV-Cross's C API bound 1:1: SPIR-V reflected and cross-compiled to MSL, GLSL and HLSL. Installs `spirv-cross` with it | Shaders, GPU |
| [vulkan](https://github.com/php-io-extensions/vulkan) | 0.12.0 | `php8.x-vulkan`, `php8.x-zts-vulkan` | Vulkan bound 1:1: devices, memory, pipelines, commands and swapchains. Installs `vulkan-loader` and `molten-vk` with it | GPU, 3D graphics |
| [gstreamer](https://github.com/php-io-extensions/gstreamer) | 0.12.0 | `php8.x-gstreamer`, `php8.x-zts-gstreamer` | GStreamer 1.24 bound 1:1: core, app, video, audio and pbutils. Installs `gstreamer`, `glib` and `gettext` with it | Audio, video |
| [miniaudio](https://github.com/php-io-extensions/miniaudio) | 0.12.0 | `php8.x-miniaudio`, `php8.x-zts-miniaudio` | miniaudio 0.11.26 bound 1:1. The library is compiled in | Audio |
| [box2d](https://github.com/php-io-extensions/box2d) | 0.12.0 | `php8.x-box2d`, `php8.x-zts-box2d` | Box2D 3.3.0 bound 1:1. The library is compiled in | Physics |
| [open-gl](https://github.com/php-io-extensions/open-gl) | 0.12.0 | `php8.x-opengl`, `php8.x-zts-opengl` | The OpenGL 4.1 core / OpenGL ES 3 calls both dialects share, bound 1:1, with CGL on macOS | GPU, 3D graphics |
| [yuv](https://github.com/php-io-extensions/yuv) | 0.12.0 | `php8.x-yuv`, `php8.x-zts-yuv` | libyuv bound 1:1, plane pointers as integer addresses. Installs `libyuv` with it, which this tap builds (release `libyuv-1993`) because Homebrew has none | Video |
| [parallel](https://github.com/krakjoe/parallel) | 1.2.16 | `php8.x-zts-parallel` | Threads for PHP, by Joe Watkins. Built from its own repository, and for the thread-safe PHP only, which it requires | Concurrency |

All are out for every macOS release and PHP series below, for Homebrew's PHP and the thread-safe PHP, except parallel, which is for the thread-safe PHP alone.

### Sets

A set is one formula that installs several extensions for one PHP, each enabled:

| Set | For | Installs |
|---|---|---|
| `php8.x-zts-extended` | the thread-safe PHP | parallel, kqueue, multicurl, posi |
| `php8.x-extended` | Homebrew's PHP | kqueue, multicurl, posi. parallel does not load in a PHP without thread safety |
| `php8.x-mackit` | Homebrew's PHP | appkit, avkit, metal, posi, spirv-cross |
| `php8.x-zts-mackit` | the thread-safe PHP | appkit, avkit, metal, posi, spirv-cross |

A set's extensions come from this tap too, and Homebrew loads them only from a tap that is trusted. Naming the set with the tap in front trusts the set alone, and the install is refused at its first extension. Trust the tap first:

```bash
brew trust php-io-extensions/tap
brew install php-io-extensions/tap/php8.4-zts-extended
```

For `mackit`, choose the command that matches your [PHP installation](#1-choose-the-php). Replace `8.4` with `8.5` or `8.6` as needed.

```bash
brew install php-io-extensions/tap/php8.4-mackit      # Homebrew's PHP
brew install php-io-extensions/tap/php8.4-zts-mackit  # thread-safe PHP
```

If you only need AVKit, install `php8.4-avkit` or `php8.4-zts-avkit` from the tap. AVKit uses the PHP `appkit` extension only for testing.

A set depends on its extensions without pinning a version, so `brew upgrade` brings each one's new releases. What a set holds is written in [`sets/`](sets), one file per set. The `extended` set uses kqueue where APT uses epoll. The macOS-only [`mackit` set](sets/mackit) becomes available for each PHP build once all five extension formulae are in the tap.

To see what the tap carries right now:

```bash
brew tap php-io-extensions/tap
ls "$(brew --repository php-io-extensions/tap)/Formula"
```

| | |
|---|---|
| macOS | 15 Sequoia and 26 Tahoe. A newer macOS takes the newest bottle there is |
| CPUs | Apple silicon. No bottle is built for an Intel Mac, because the thread-safe PHP has none there |
| PHP | 8.4, 8.5 and 8.6 |
| Extensions | Any php-io-extension that builds on macOS joins by releasing through this tap, and an extension from elsewhere by a line in [`extensions/upstream`](extensions/upstream) |

Each extension becomes two formulae for each PHP series, or one where it supports only one kind of PHP:

| Formula | For | Module | Enabled by |
|---|---|---|---|
| `php8.4-<ext>` | Homebrew's PHP 8.4 | `/opt/homebrew/opt/php8.4-<ext>/<ext>.so` | `/opt/homebrew/etc/php/8.4/conf.d/<priority>-<ext>.ini` |
| `php8.4-zts-<ext>` | the thread-safe PHP 8.4 | `/opt/homebrew/opt/php8.4-zts-<ext>/<ext>.so` | `/opt/homebrew/etc/php/8.4-zts/conf.d/<priority>-<ext>.ini` |

An underscore in an extension's name is a hyphen in its formula name.

## Install

### 1. Choose the PHP

An extension is packaged once for each PHP that can load it, and the formula's name says which one it is for.

**Homebrew's PHP**, `php8.4-<ext>`. Two taps package PHP 8.4 under the name `php@8.4`: Homebrew itself and [shivammathur/php](https://github.com/shivammathur/homebrew-php). Both read the same `conf.d` folder and the module loads into either, so the formula installs neither. Have one of them installed:

| | PHP 8.4 | PHP 8.5 | PHP 8.6 |
|---|---|---|---|
| Homebrew | `brew install php@8.4` | `brew install php@8.5` | `brew install php` |

**The thread-safe PHP**, `php8.4-zts-<ext>`. Homebrew packages no ZTS build. [shivammathur/php](https://github.com/shivammathur/homebrew-php) does, as `php@8.4-zts`, `php@8.5-zts` and `php@8.6-zts`, and it installs beside Homebrew's PHP without replacing it. Installing an extension for it installs it as well. Homebrew loads a formula from a tap only after it is trusted, and refuses the install otherwise, so trust that tap first:

```bash
brew tap shivammathur/php
brew trust shivammathur/php
```

To trust one PHP instead of the whole tap, name it with `--formula`. Trust goes by a formula's real name, and the newest series has none of its own: `php@8.6-zts` is `shivammathur/php/php-zts`.

```bash
brew trust --formula shivammathur/php/php@8.4-zts
```

### 2. Install the extension

```bash
brew install php-io-extensions/tap/php8.4-kqueue        # for Homebrew's PHP
brew install php-io-extensions/tap/php8.4-zts-kqueue    # for the thread-safe PHP
```

Either, or both on the same Mac. Written with the tap's name in front, the install trusts that one formula and nothing else in the tap. The extension is loaded from the next run of that PHP:

```bash
"$(brew --prefix php@8.4)/bin/php" --ri kqueue
"$(brew --prefix shivammathur/php/php@8.4-zts)/bin/php" --ri kqueue
```

### Versions and upgrades

A formula's version is the extension's version. `brew upgrade` installs a newer one when the tap has it.

A formula belongs to a PHP *series*, not a patch release: `php8.4-kqueue` loads into every PHP 8.4.x. A PHP patch release never forces an extension to be reinstalled or rebuilt.

The formula owns its `.ini` file and writes it on every install and upgrade. A file of the same name from another installer, such as an extension's `install-macos.sh`, is replaced.

### Removing

Homebrew has no step that runs when a formula is removed, so the `.ini` stays behind and PHP warns that it cannot load the module. Remove both:

```bash
brew uninstall php8.4-kqueue
rm "$(brew --prefix)/etc/php/8.4/conf.d/"*-kqueue.ini
```

## How a bottle gets here

1. A version tag is pushed in an extension's repository, which asks this tap to build that tag.
2. One build runs on the oldest macOS release listed, and builds every PHP series in turn, updating Homebrew and installing the PHPs once for all three. An extension that asks for per-release bottles gets one such build on each release.
3. For each series the build writes its two formulae from the extension's own files and compiles both, against Homebrew's PHP and against the thread-safe PHP.
4. Each compiled formula is packed into a bottle and removed. It is then installed from the bottle, the way a user gets it. PHP has to report the extension loaded through the `.ini` the formula wrote, and then the extension's own suite has to pass on each PHP it supports.
5. Only if every build passed, the bottles are uploaded as assets of a release in this repository, each formula is installed once more from the uploaded bottle, and the formulae are pushed with the bottles' checksums in them.

A failure anywhere stops the release. Nothing of it is published.

Homebrew checks a downloaded bottle against the checksum in the formula, and the formula comes from this repository over git. There is no separate signing key.

## Releasing an extension

### What your repository has to hold

Nothing about an extension is kept in this tap by hand. A build reads it from the extension's own files:

| Read from | Becomes |
|---|---|
| `#define PHP_<NAME>_VERSION "…"` in a header in the root folder | the formula's version. The tag's name is not used, so the header at that tag has to say the version being released |
| `composer.json`: `php-ext.extension-name` | the module's name, and the formula name with `_` as `-` |
| `composer.json`: `php-ext.priority` | the order of the `.ini` file. 20 when absent |
| `composer.json`: `php-ext.configure-options` | the one named `enable-<extension>` or `with-<extension>`, if listed with `needs-value` false, is given to `./configure`. Any other option is left off, the way PIE builds an extension when asked for nothing more |
| `composer.json`: `php-ext.support-nts`, `php-ext.support-zts` | which of the two formulae is written. Both when absent |
| `composer.json`: `name`, `description`, `license` | the formula's homepage on GitHub, its description and its license |
| `composer.json`: `require` entries named `ext-*` | extensions the PHP has to have compiled in. The build stops if it does not |
| `composer.json`: `extra.venusian.system.brew.build` | the Homebrew formulae the build needs, such as `curl` |
| `composer.json` → `require-dev` entries named `ext-*` | PHP extensions needed only by the suite. Each PHP gets its own matching bottles before Pest or PHPT runs |
| `tests/`, and Pest in `require-dev` | the gate: `composer install`, then `vendor/bin/pest`, on each PHP. Without Pest in `require-dev`, the `.phpt` files under `tests/` are the gate, run by that PHP's own `run-tests.php` |

For example, a suite that uses AppKit and POSI declares them alongside Pest.

```json
{
    "require-dev": {
        "pestphp/pest": "^5.0",
        "ext-appkit": "^0.12.0",
        "ext-posi": "*"
    }
}
```

For PHP 8.4, the runner installs `php8.4-appkit` and `php8.4-posi` for NTS and `php8.4-zts-appkit` and `php8.4-zts-posi` for ZTS. It skips modules already loaded by that PHP. An underscore in a module name becomes a hyphen in the formula name. Publish the dependency bottles first. A missing bottle or a module that fails to load stops the run. Pest suites also check Composer's platform requirements on each PHP. Installing the finished extension does not install its test dependencies.

The libraries the built module links are not declared anywhere either. A build reads them from the module and makes them run-time dependencies of the formula, so a Mac that installs the bottle gets them; the rest of `extra.venusian.system.brew.build` stays a build dependency.

Three things follow from how the build runs:

- **Only committed files are built.** The source of a formula is GitHub's archive of the commit the tag names.
- **The suite runs on every series.** Its dependencies have to install on the newest PHP in [`php-series`](php-series) as well as the oldest.
- **The suite runs on a GitHub macOS runner.** There is no display session to rely on and no device attached.

### From a tag

Copy [`extensions/tag-workflow.yml`](extensions/tag-workflow.yml) to `.github/workflows/brew.yml` in the extension's repository, once. From then on, pushing a tag that starts with `v` builds and publishes that version:

```bash
git tag v0.12.1
git push origin v0.12.1
```

### From another repository

An extension that is not kept under php-io-extensions, such as parallel, has a line in [`extensions/upstream`](extensions/upstream): its name and its GitHub repository. Builds clone it from there, and its source archive and homepage are that repository's.

It has no tag workflow of ours. Instead `upstream.yml` looks at each one's latest GitHub release once a day, and starts `extension.yml` for a version that is not in `Formula/` yet. A version whose build failed is not started again; the failed run says why, and a new run is started by hand.

### By hand

The same build, for any tag, branch or commit, started from the Actions tab or from a terminal:

```bash
gh workflow run extension.yml -R php-io-extensions/homebrew-tap -f extension=multicurl -f ref=v0.12.0
gh workflow run extension.yml -R php-io-extensions/homebrew-tap -f extension=multicurl -f ref=v0.12.0 -f releases=tahoe
```

`releases` names the macOS releases to build. Left out, the extension decides: it is built once, on the oldest release listed, and that bottle serves every release, because a newer macOS installs a bottle built on an older one. An extension that binds what only a newer SDK has is built on every release instead; it says so in its `composer.json`:

```json
"extra": { "venusian": { "system": { "brew": { "bottles": "per-release" } } } }
```

A run of a version that is already published adds its bottles to the ones the formula has.

A bottle built again replaces the uploaded file of the same name. Its version has not changed, so a Mac that already installed it is not offered the new build. Releasing a fix means a new version of the extension.

## Working on this repository

### Layout

| Path | What it is |
|---|---|
| [`releases`](releases) | One line per macOS release, oldest first: its name as Homebrew's bottle tag spells it (`golden_gate`), the label of the runner it is built on, and its macOS number |
| [`repo/tap-checkout.sh`](repo/tap-checkout.sh) | Makes a checkout the tap Homebrew knows for the length of a job, and puts a runner's own copy of the tap back afterwards |
| [`php-series`](php-series) | One line per PHP series: series, the formula of Homebrew's PHP, the formula of the thread-safe PHP |
| `Abstract/php-io-extension.rb` | What every formula shares: the build, the `.ini`, the test |
| `Formula/` | The published formulae. Written by the workflows, never by hand |
| `extensions/formula.rb` | Writes the formulae of an extension for one series from its `composer.json` |
| `extensions/build.sh` | Builds, bottles, installs from the bottle and tests the formulae of one series |
| [`extensions/upstream`](extensions/upstream) | Extensions built from a repository outside php-io-extensions |
| [`sets`](sets) | One file per set: its version, and the extensions it installs for each kind of PHP |
| `repo/sets.sh`, `repo/sets.rb` | Publish each set's file as the release `set-<name>-<version>` and write its formulae, where every extension it lists has a formula |
| `extensions/test-dependencies.sh` | Installs missing `require-dev` extensions for the PHP running the tests |
| `extensions/test.sh` | Runs the extension's suite against the installed formulae |
| `repo/merge.sh` | Gives the formulae their bottle lines and lays the bottles out for upload |
| `.github/workflows/` | The same scripts on GitHub's Macs |
| `dist/` | Bottles of a commit GitHub has. Not in git |
| `practice/` | Bottles of a commit only this Mac has. Never published. Not in git |
| `release/` | Bottles under their upload names, written by `repo/merge.sh`. Not in git |

### The workflows

| Workflow | Started by | Does |
|---|---|---|
| `extension.yml` | a tag in an extension's repository, or by hand | builds one extension for every macOS release and PHP series, then publishes |
| `publish.yml` | `extension.yml` | writes the bottle lines, uploads the bottles to a release named `<extension>-<version>`, installs each formula from the upload, writes and installs the sets, pushes `Formula/` |
| `sets.yml` | a push to `main` that changes `sets/`, or by hand | writes and installs the sets, pushes `Formula/` |
| `upstream.yml` | once a day, or by hand | starts `extension.yml` for each new release of an extension in `extensions/upstream` |

A set's file is the source its formulae download, with its checksum in them. A file changed under a version already released stops the run: raise the version in the file.

Publishing runs one at a time, each run starting from what the one before it pushed.

One secret, set once:

| Secret | Where | What it is |
|---|---|---|
| `BREW_DISPATCH_TOKEN` | the organization, available to the extension repositories | a fine-grained personal access token for `php-io-extensions/homebrew-tap` with "Contents: read and write", which is what lets another repository start a workflow here |

The upload and the push need no repository setting. The workflows ask for write access to this repository's contents themselves.

### Adding a PHP series

Add a line to [`php-series`](php-series). Homebrew names its newest PHP `php` and every older one `php@<series>`, so when a new series comes out the line of the one before it changes from `php` to `php@<series>`. A formula refuses to build against a PHP of another series.

Then run every extension through `extension.yml` once more, which builds it for all the series listed.

### Adding a macOS release

Add a line at the end of [`releases`](releases) with the label of a runner on that macOS and its macOS number. The runner's user has to own the Homebrew in `/opt/homebrew`: a build installs and removes formulae there. The list goes from the oldest macOS to the newest: the publish job runs on the newest one built, because a newer macOS installs an older bottle and never the reverse. Then build each extension for it, naming the new release so the published bottles are left alone:

```bash
gh workflow run extension.yml -R php-io-extensions/homebrew-tap -f extension=kqueue -f ref=v0.12.0 -f releases=tahoe
```

### Building on your own Mac

The scripts need Homebrew, `git` and the Xcode Command Line Tools. They install the PHPs they build against.

| Variable | Read by | Meaning | When unset |
|---|---|---|---|
| `EXTENSION_SOURCE` | `extensions/build.sh` | the extension's repository | the folder named after the extension, beside this one |
| `TAP_NAME` | `extensions/build.sh` | the name this checkout is tapped under | `php-io-extensions/tap` |

Both formulae of a series, then the suite on both PHPs. The optional last argument of `build.sh` is a tag or commit; `HEAD` when left out:

```bash
./extensions/build.sh kqueue 8.4 v0.12.0
./extensions/test.sh ../kqueue 8.4
```

`build.sh` makes this checkout the tap `php-io-extensions/tap` on the Mac, and leaves both formulae installed. On a Mac that has the published tap installed, give the checkout another name, so the two stay apart:

```bash
TAP_NAME=php-io-extensions-practice/tap ./extensions/build.sh ftdi 8.4
```

A commit GitHub has is built from GitHub's archive and lands in `dist/`. A commit only the Mac has is packed locally and lands in `practice/`, so a practice bottle cannot be mistaken for one to publish.

The bottle lines, as the publish workflow writes them:

```bash
./repo/merge.sh dist
```
