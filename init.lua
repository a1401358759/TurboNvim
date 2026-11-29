vim.g.startup_ns = vim.uv.hrtime()

-- Cache bytecode of Lua modules. Enable before the first require.
vim.loader.enable()

-- Skip unused builtin plugins before they load.
for _, name in ipairs({
  "editorconfig",
  "gzip",
  "matchit",
  "netrwPlugin",
  "shada",
  "tarPlugin",
  "tohtml",
  "tutor",
  "zipPlugin",
}) do
  vim.g["loaded_" .. name] = 1
end

-- lingua's own keys overlap this config. The spec below sets the ones that fit.
vim.g.lingua_no_maps = true

require("config.options")
require("config.autocmds")
require("config.keymaps")
require("config.pack")

local colorscheme = os.getenv("NVIM_COLORSCHEME") or "tokyonight"
local ok, err = pcall(vim.cmd.colorscheme, colorscheme)
if not ok then
  vim.notify(err, vim.log.levels.ERROR)
end
