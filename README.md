## Calcit Editor

> Intuitive S-expressions editing for Calcit.

Browse source in <a href="https://repo.calcit-lang.org/calcit-viewer/?repo=calcit-lang/editor" target="_blank" rel="noopener noreferrer">Calcit Viewer</a>.

- **Auto Layout**: expressions in blocks and inline-blocks, styled with CSS
- **Structural Editing**: intuitive way of structural editing as nested expressions
- **Call Stack Navigation**: more fine-grained functions navigation
- **Collaboration**: changes real-time synced among multiple clients via WebSockets

One function/definition in a screen, `Command d` to open called function at next tab, `Command j` `Command k` `Command i` to switch. Screenshots from Chrome App:

![Expression editor](https://pbs.twimg.com/media/GWufWGta8AEnvjB?format=jpg&name=4096x4096)

Based on DOM/CSS, easy for another theme:

![Styling](https://pbs.twimg.com/media/GWufaXJXUAcYvjh?format=jpg&name=4096x4096)

`Command p` to search and jump inspired by Sublime Text :

![Search panel](https://pbs.twimg.com/media/GWufe_4XUAAcDFS?format=jpg&name=4096x4096)

Browse definitions in a dependency tree:

![Definitions browser](https://pbs.twimg.com/media/GWufpu7XUAE0-O0?format=jpg&name=4096x4096)

### Usages

![npm CLI of @calcit/editor](https://img.shields.io/npm/v/@calcit/editor.svg)

Install CLI and start a local WebSocket server, it uses `calcit.cirru` as a snapshot file:

```bash
npm i -g @calcit/editor
ct
```

UI of the editor is a webapp on http://editor.calcit-lang.org/?port=6001

You may try with my project templates:

- simple virtual DOM playground [calcit-workflow](https://github.com/mvc-works/calcit-workflow)
- a toy Node.js script [calcit-nodejs-workflow](https://github.com/mvc-works/calcit-nodejs-workflow)

To build this checkout, pair Calcit CLI and `@calcit/procs` at 0.61.0, reinstall dependencies, and rebuild both the server and the page. The module graph uses gen-code 0.0.36, WS-EDN 0.3.12 and JS-FFI 0.2.34, and the matching released Respo and Recollect versions. Stop the local server before updating, restart it after rebuilding, and reload each open editor page.

The installed Calcit CLI must match the target project's version in `deps.cirru`. The editor uses that CLI to prepare source views and save changes; a version mismatch can prevent the project from opening. Upgrade the project first or run the editor with its matching CLI.

If the Snapshot changed while an editor archive has pending changes, non-overlapping changes are reconciled automatically. Overlapping changes open a recovery view with saving disabled: copy the pending edits elsewhere before closing, because changes made in that view are not saved. The original archive and current Snapshot remain untouched. Archives without a complete baseline or with a different package are not recovered automatically.

Don't forget to check out [keyboard shortcuts](https://github.com/calcit-lang/editor/wiki/Keyboard-Shortcuts). My old [introduction videos](https://www.youtube.com/watch?v=u5Eb_6KYGsA&t) can be found on YouTube.

### Options

CLI variables for compiling code directly from `calcit.cirru`:

```bash
op=compile ct
```

The web UI takes several query options:

```
http://editor.calcit-lang.org/?host=localhost&port=6001
```

- `port`, defaults to `6001`
- `host`, defaults to `localhost`, connects via WebSocket

Code is emitted in `calcit.cirru` by pressing `Command s`. One extra file will be emitted:

- `.compact-inc.cirru` contains diff information from latest modification of per definition.

It would be used in [calcit-runner](https://github.com/calcit-lang/calcit_runner.rs).

When server is stopped with `Control c`, `calcit.cirru` is also updated.

There are also several options in `:configs` field in `calcit.cirru`:

- `port`, defaults to `6001`

Editor UI is decoupled with WebSocket server, so it's okay to connect remote server from multiple pages with all expressions synced in real-time.

### Workflow

Previously it's https://github.com/Cirru/calcit-editor which is for ClojureScript. And this repo is for Calcit-js only.

### License

MIT
