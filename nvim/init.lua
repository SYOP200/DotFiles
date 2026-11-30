require("config.options")
require("config.lazy")
require("config.keymaps")
require("config.autocmds")

pcall(vim.cmd.colorscheme, "espresso")
