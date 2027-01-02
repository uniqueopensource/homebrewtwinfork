<div align="center">

<h1>TwinFork for Homebrew</h1>

**Install TwinFork on macOS and Linux with Homebrew.**

[Website](https://uniqueoss.com) · [Issues](https://github.com/uniqueopensource/homebrewtwinfork/issues)

[![Tests](https://github.com/uniqueopensource/homebrewtwinfork/actions/workflows/test.yml/badge.svg?branch=main)](https://github.com/uniqueopensource/homebrewtwinfork/actions/workflows/test.yml)
[![GitHub stars](https://img.shields.io/github/stars/uniqueopensource/homebrewtwinfork?logo=github&label=stars&color=F5B301)](https://github.com/uniqueopensource/homebrewtwinfork/stargazers)
[![License](https://img.shields.io/badge/license-MIT-2EA44F)](LICENSE)

</div>

Use the full Git URL when adding this tap. Its repository name is `homebrewtwinfork`.

```sh
brew tap uniqueopensource/twinfork https://github.com/uniqueopensource/homebrewtwinfork.git
brew install uniqueopensource/twinfork/twinfork
twinfork --version
```

The formula installs the CLI and the example project. Use a temporary directory to try the checkout scenario.

```sh
demo=$(mktemp -d)
cp -R "$(brew --prefix twinfork)/share/twinfork/examples/shop/." "$demo/"
cd "$demo"
twinfork init
twinfork up --offline
twinfork fork checkout --offline
twinfork verify checkout
```

The project uses synthetic data and local services. See the [project guide](https://github.com/uniqueopensource/TwinFork) for platform requirements, supported operations and verification results.

<!-- CONTRIBUTORS:START -->
<h2>Contributors <a href="https://github.com/uniqueopensource/homebrewtwinfork/graphs/contributors"><img src="https://raw.githubusercontent.com/uniqueopensource/homebrewtwinfork/main/.github/contributors/count.svg" alt="2" height="20" align="top"/></a></h2>
<p>
  <a href="https://github.com/claude" title="claude"><img src="https://raw.githubusercontent.com/uniqueopensource/homebrewtwinfork/main/.github/contributors/claude.svg" width="40" height="40" alt="claude"/></a>
  <a href="https://github.com/KPhanindraReddy" title="KPhanindraReddy"><img src="https://raw.githubusercontent.com/uniqueopensource/homebrewtwinfork/main/.github/contributors/kphanindrareddy.svg" width="40" height="40" alt="KPhanindraReddy"/></a>
</p>
<!-- CONTRIBUTORS:END -->
