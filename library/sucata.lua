---@meta

---Sucata Game Engine - Main API
---@class sucata
sucata = {}

---true when the game runs with `sucata run`, false in a built game
---@type boolean
sucata.debug = ...

---Registers an addon. Addons run in every frame phase ordered by `order`, each in its own protected call
---@generic T : Addon
---@param addon T|string The addon table, or a module name to require
---@return T addon The registered addon
function sucata.use(addon) end

---Runs a function every time a file is hot reloaded while the game runs with `sucata run`
---@param callback fun(path: string) Called with the reloaded file as a `src://` path (or the absolute path of main.lua)
---@return fun(path: string) callback The same function, to pass to sucata.off_reload
function sucata.on_reload(callback) end

---Stops calling a function registered with sucata.on_reload
---@param callback fun(path: string) The function returned by sucata.on_reload
function sucata.off_reload(callback) end

---@class State
---@field id? number The unique identifier of the entity, will have an id when spawned
---@field [string] any Custom properties - you can add any field you want to the entity

---@class Behaviour
---@field init fun(state: State)? Called once when the entity is spawned
---@field tick fun(state: State, dt: number)? Called every frame; dt is the delta time in seconds, already scaled by the time scale
---@field draw fun(state: State)? Called every frame after tick; drawing is allowed here
---@field free fun(state: State)? Called once when the entity is destroyed or the game closes

---@class Addon
---@field order? number When the addon runs in every phase, lower first. sucata.time is -1000, the root 0 and sucata.scene 100 (default: 0)
---@field name? string Name used in error messages
---@field init fun(dt: number)? Called once when the game starts
---@field tick fun(dt: number)? Called every frame
---@field draw fun(dt: number)? Called every frame after tick; drawing is allowed here
---@field late fun(dt: number)? Called at the end of every frame, after drawing
---@field free fun(dt: number)? Called once when the game closes

---@class Root : Addon

---@class Entity
---@field state State The state of the entity
---@field behaviours? Behaviour[] List of behaviours attached to the entity

---@class Timer
---@field time number The duration of the timer in seconds
---@field auto_start? boolean Whether the timer should start automatically (default: true)
---@field one_shot? boolean Whether the timer should only run once (default: true)
---@field loop? boolean Whether the timer should loop (default: false)

---@alias RGBAColor number[] RGBA color as {r, g, b, a?} with values 0.0-1.0; a is optional and defaults to 1.0

---@class Vector2
---@field x number
---@field y number

---@class Rect
---@field x number The x position
---@field y number The y position
---@field width number The width
---@field height number The height

---@class ScreenRelativeRect
---@field top? number Top position as percentage (0-1) (default: 0)
---@field left? number Left position as percentage (0-1) (default: 0)
---@field right? number Right position as percentage (0-1) (default: 0)
---@field bottom? number Bottom position as percentage (0-1) (default: 0)

---@class AudioProps
---@field sound string Path to the sound file (.wav, .mp3, .ogg or .flac)
---@field volume? number Volume of the sound (default: 1.0)
---@field pitch? number Pitch of the sound (default: 1.0)
---@field group? string Audio group (default: "default")
---@field loop? boolean Whether the sound should loop (default: false)

---Shared optional overrides accepted by every sucata.ui.draw_* widget call.
---@class UIStyle
---@field x? number Overrides the widget's auto-layout x position; must be set together with y/width/height
---@field y? number Overrides the widget's auto-layout y position; must be set together with x/width/height
---@field width? number Overrides the widget's auto-layout width; must be set together with x/y/height
---@field height? number Overrides the widget's auto-layout height; must be set together with x/y/width
---@field text_size? number Text pixel height (default font height is 18); scales the bitmap font, large values look blocky
---@field color? RGBAColor Text color as {r, g, b, a?}
---@field background_color? RGBAColor Widget frame/background color as {r, g, b, a?}
---@field border_color? RGBAColor Border color as {r, g, b, a?}; set alpha to 0 to hide the border

---@class UIWindowProps : UIStyle
---@field title? string Window title, also used as its unique id (default: "Window")
---@field x? number The x position (default: 40)
---@field y? number The y position (default: 40)
---@field width? number The width (default: 200)
---@field height? number The height (default: 150)
---@field transparent? boolean Hide the window body background, keeps the title bar (default: false)
---@field movable? boolean Whether the title bar can be dragged to move the window (default: true)
---@field resizable? boolean Whether the resize handle is shown (default: true)

---@class UITextWidgetProps : UIStyle
---@field text? string The text to display (default: "")

---@class UIButtonProps : UIStyle
---@field text? string The button label (default: "")

---@class UICheckboxProps : UIStyle
---@field id string Unique key used to persist the checked state across frames
---@field text? string The checkbox label (default: "")

---@class UISliderProps : UIStyle
---@field id string Unique key used to persist the value across frames
---@field value? number Initial value; only used the first time this id is seen (default: 0)
---@field low? number Minimum value (default: 0)
---@field high? number Maximum value (default: 100)
---@field step? number Step increment; 0 means continuous (default: 0)

---@class UITextboxProps : UIStyle
---@field id string Unique key used to persist the typed text across frames
---@field text? string Initial text; only used the first time this id is seen (default: "")

---@class UIPopupProps
---@field name string Unique popup id, matching the name passed to sucata.ui.popup_open

---@class UIHeaderProps : UIStyle
---@field text? string The header label, also used as its unique id (default: "")
---@field expanded? boolean Whether it's expanded the first time this label is seen (default: false)

---@class UITreeNodeProps : UIStyle
---@field text? string The tree node label, also used as its unique id (default: "")
---@field expanded? boolean Whether it's expanded the first time this label is seen (default: false)

---@class UILayoutRowProps
---@field widths? number[] Column widths in pixels: positive is a fixed width, negative fills remaining row space (e.g. -1 takes up the rest), 0/omitted uses the widget's default width. Row wraps to the next line after `#widths` widgets are drawn.
---@field height? number Row height in pixels; 0/omitted uses the widget's default height (default: 0)

---The table returned by manifest.lua: game name, icon, window settings and build rules for assets
---@class sucata.Manifest
---@field name? string Name of the built executable, and the window title when window.title is not set (default: project folder name)
---@field icon? string Window and executable icon as a src:// path; sucata build --icon takes precedence
---@field window? sucata.ManifestWindow Window settings applied before the window is created
---@field graphics? sucata.ManifestGraphics Sizes of the renderer resource pools
---@field assets? sucata.ManifestAssets Rules sucata build uses to process assets
---@field version? string Version of the game or addon, shown by sucata addons
---@field addons? table<string, string> Addons by the name used with require, mapped to a source: a registry range ("^1.2.0"), "github:user/repo#^1.0.0", "git+https://host/repo.git#main" or "file:../folder"
---@field native? table<string, string|sucata.ManifestNative> Native libraries for FFI by name, loaded with ffi.load("native://name"); sucata build copies them next to the executable

---@class sucata.ManifestNative
---@field windows? string|string[] File (or files, the first is loaded) for Windows, as src:// paths
---@field macos? string|string[] File (or files, the first is loaded) for macOS, as src:// paths
---@field linux? string|string[] File (or files, the first is loaded) for Linux, as src:// paths

---@class sucata.ManifestGraphics
---@field image_pool_size? number How many images (textures, render targets) can exist at the same time (default: 1024)
---@field view_pool_size? number How many views can exist at the same time, about twice image_pool_size (default: 2048)

---@class sucata.ManifestWindow
---@field title? string Window title (default: name, then "Sucata")
---@field width? number Window width in pixels (default: 800)
---@field height? number Window height in pixels (default: 600)
---@field vsync? boolean|number VSync (default: 1)
---@field max_fps? number Frame rate cap, 0 = uncapped (default: 60)
---@field keep_aspect? boolean|number 0 = off, 1 = keep aspect with bars, 2 = crop; true = 1 (default: 0)
---@field fullscreen? boolean Start in fullscreen (default: false)
---@field high_dpi? boolean Render at the display's native resolution on high-DPI screens (default: true)
---@field mouse_visible? boolean Show the mouse cursor (default: true)
---@field mouse_lock? boolean Lock the mouse cursor to the window (default: false)

---@class sucata.ManifestAssets
---@field textures? table<string, sucata.ManifestTextureRule> Path patterns ("default", "sprites/*", "sprites/**", or an exact src:// path) mapped to texture settings

---@class sucata.ManifestTextureRule
---@field max_size? number Largest width or height the image is packed with; bigger images are scaled down (default: no limit)
---@field filter? "smooth"|"nearest" How the image is scaled down (default: "smooth")
