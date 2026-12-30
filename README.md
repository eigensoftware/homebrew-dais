# eigensoftware/homebrew-dais

Homebrew tap for [Dais](https://dais.sh) ([github.com/eigensoftware/dais](https://github.com/eigensoftware/dais)) — authored state machines, founder gates, an 18-tool MCP server for [T3 Code](https://t3.codes), and a dual-theme 3D headquarters.

## Install

```sh
brew install eigensoftware/dais/dais
```

or:

```sh
brew tap eigensoftware/dais
brew install dais
```

## After installing

Initialize a workspace, scaffold a department, and open the local 3D HQ:

```sh
dais init ~/my-company
mkdir -p ~/.dais && echo "home=$HOME/my-company" > ~/.dais/config
dais scaffold product --template coding
dais lint
dais web
```

Then register Dais as an MCP server in [T3 Code](https://t3.codes) with `command: "dais"`, `args: ["mcp"]`.

See [dais.sh/docs.html](https://dais.sh/docs.html) for the full documentation.
