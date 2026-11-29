# VarsViewer

Allow to view/edit game internals variables (named `VARS` and `CVARS` in scripts), view/clear internal cache, inspect actors/objects, in realtime.

## Supported
* Alone in the Dark 1 (CD-ROM, floppy, demo)

## Command-line arguments
```
VarsViewer [-view {vars|cache|actor|object}]
           [-width WIDTH]
           [-height HEIGHT]
```

## Commands 

| Key | Description |
| :-: | - |
| <kbd>F1</kbd> / <kbd>F2</kbd> / <kbd>F3</kbd> / <kbd>F4</kbd> | vars / cache / actor / object view
| <kbd>control</kbd> + <kbd>mouse wheel</kbd> | zoom in/out
| <kbd>f</kbd> | freeze capture

### Vars
| Key | Description |
| :-: | - |
| <kbd>s</kbd> | save state
| <kbd>c</kbd> | compare current state with saved state

### Cache
| Key | Description |
| :-: | - |
| <kbd>s</kbd> | change sort mode (default, memory, lru)
| <kbd>space</kbd> | display cache entries timestamp / name
| <kbd>F5</kbd> | clear all cache entries

### Actors / objects
| Key | Description |
| :-: | - |
| <kbd>space</kbd> | show/hide inactive actors/objects
| <kbd>tab</kbd> | compact/full view
| <kbd>page up</kbd> / <kbd>page down</kbd> / <kbd>mouse wheel</kbd> | scroll
| <kbd>mouse click</kbd> on column header | hide column
| <kbd>r</kbd> | reset columns visible state

