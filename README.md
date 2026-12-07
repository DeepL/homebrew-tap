# DeepL Homebrew Tap

Homebrew formulae for DeepL tools.

```bash
brew install deepl/tap/<formula>
```

| Formula | Installs | Source |
| --- | --- | --- |
| `deepl-cli` | The `deepl` command | [DeepL/deepl-cli](https://github.com/DeepL/deepl-cli) |

## Maintaining

Each formula is bumped by its own project's release workflow, which rewrites `url` and `sha256` and pushes to `main`. Don't edit those two lines by hand.

To add a formula, put it in `Formula/<name>.rb` and check it before merging:

```bash
brew style Formula/<name>.rb
brew audit --strict deepl/tap/<name>
brew install --build-from-source deepl/tap/<name> && brew test deepl/tap/<name>
```
