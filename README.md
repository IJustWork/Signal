# ⚠️ The following text has been AI generated as I don't currently have the time to write it myself ⚠️

# Signal.luau

A lightweight, memory-safe, and strictly type-checked custom event signal class for Luau and Roblox. 

Engineered for high-performance environments, this module utilizes a doubly linked-list architecture to handle event connections. This ensures $O(1)$ connection removals, safe iteration during firing, and absolute prevention of memory leaks in large-scale codebases.

---

## Features

* **Strictly Typed:** Fully utilizes Luau's generic variadics (`T...`) for flawless type inference and autocomplete across your codebase.
* **Doubly Linked-List Architecture:** Connections are stored as nodes, allowing for instantaneous, memory-safe cleanup without array shifting overhead.
* **Zero Memory Leaks:** Explicit node reference cleanup upon disconnection ensures garbage collection is never blocked.
* **Asynchronous Execution:** Utilizes `task.spawn` for non-blocking callback execution, protecting the main event loop from yielding errors.

---

## Installation

Simply drop `Signal.luau` into your project structure (e.g., `ReplicatedStorage` or `ServerScriptService`) and require it in your scripts. It is fully compatible with Rojo workflows.

---

## API Reference

### `Signal.new()`
Creates and returns a new Signal instance.
```luau
local Signal = require(path.to.Signal)
local onPlayerLevelUp = Signal.new<Player, number>()
