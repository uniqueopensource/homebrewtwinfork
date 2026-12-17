# TwinFork for Homebrew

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
