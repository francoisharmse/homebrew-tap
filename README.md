# homebrew-tap

Homebrew tap for [CalWeave](https://github.com/francoisharmse/calweave).

## Users

```bash
brew install francoisharmse/tap/calweave
calweave-app install
```

No compiler or Command Line Tools needed on Apple Silicon: the bottle is
prebuilt. The menu bar app (`~/Applications/CalWeave.app`) is likewise
installed without any toolchain.

## Releasing a new version (maintainer)

1. In `calweave`: commit, push, `git tag vX.Y.Z && git push origin vX.Y.Z`
2. Pushing the tag starts the app repo's release workflow, which dispatches this repo's bottle workflow automatically.

   Manual fallback:

   ```bash
   gh workflow run bottle.yml --repo francoisharmse/homebrew-tap -f version=vX.Y.Z
   ```

   (or Actions → Build bottle → Run workflow in the GitHub UI)

The workflow updates the formula (source url + sha256), builds the bottle on a
macOS runner, uploads it to this repo's release for that tag, writes the bottle
block into the formula and pushes. Bottles are built on the oldest available
macOS runner so they pour on all newer macOS versions too (Apple Silicon only;
Intel Macs fall back to a source build).

## Local fallback

```bash
brew uninstall calweave
brew install --build-bottle francoisharmse/tap/calweave
brew bottle calweave
# upload the tarball to the tap release manually and edit Formula/calweave.rb
```
