---@meta

---The DevTools overlay, loaded automatically when the game runs with `sucata run`. Press F1 to toggle it
---@class sucata.devtools : Addon
sucata.devtools = {}

---Shows the DevTools window
function sucata.devtools.open() end

---Hides the DevTools window
function sucata.devtools.close() end

---Shows or hides the DevTools window
function sucata.devtools.toggle() end

---Whether the DevTools window is visible
---@return boolean open
function sucata.devtools.is_open() end

---Freezes time by setting the time scale to 0, remembering the current scale
function sucata.devtools.pause() end

---Restores the time scale saved by pause
function sucata.devtools.resume() end

---Pauses and runs a single frame
function sucata.devtools.step() end
