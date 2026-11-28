return {
  { "nvim-tree/nvim-web-devicons", lazy = true },

  -- statusline
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local function lsp_name()
        local clients = vim.lsp.get_clients({ bufnr = 0 })
        if #clients == 0 then
          return ""
        end
        return "\u{f085} " .. clients[1].name
      end

      require("lualine").setup({
        options = {
          theme = require("espresso.lualine"),
          globalstatus = true,
          component_separators = { left = "", right = "" },
          section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" },
          disabled_filetypes = { statusline = { "alpha" } },
        },
        sections = {
          lualine_a = { { "mode", icon = "\u{e7c5}" } },
          lualine_b = { "branch", "diff" },
          lualine_c = {
            { "filename", path = 1, symbols = { modified = " ●", readonly = " \u{f023}" } },
            {
              "diagnostics",
              symbols = {
                error = "\u{f057} ",
                warn = "\u{f071} ",
                info = "\u{f05a} ",
                hint = "\u{f0eb} ",
              },
            },
          },
          lualine_x = { lsp_name, "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
      })
    end,
  },

  -- dashboard: your coffee art + commands
  {
    "goolord/alpha-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      -- long strings [[ ]] so the backslashes need no escaping
      local art = {
        [[    (  )   (   )  )]],
        [[     ) (   )  (  (]],
        [[     ( )  (    ) )]],
        [[     _____________]],
        [[    <_____________> ___]],
        [[    |             |/ _ \]],
        [[    |               | | |]],
        [[    |               |_| |]],
        [[ ___|             |\___/]],
        [[/    \___________/    \]],
        [[\_____________________/]],
      }

      -- pad every line to the same width so alpha keeps the shape intact
      local width = 0
      for _, line in ipairs(art) do
        width = math.max(width, vim.fn.strdisplaywidth(line))
      end
      for i, line in ipairs(art) do
        art[i] = line .. string.rep(" ", width - vim.fn.strdisplaywidth(line))
      end

      dashboard.section.header.val = art
      dashboard.section.header.opts.hl = "EspressoDash1" -- #67b0e8 blue
      dashboard.section.footer.val = ""

      -- cd into the config dir, open init.lua, and show the file tree there
      local config_dir = vim.fn.fnameescape(vim.fn.stdpath("config"))
      local open_config = "<cmd>cd " .. config_dir
        .. " | edit init.lua | NvimTreeToggle " .. config_dir .. "<cr>"

      dashboard.section.buttons.val = {
        dashboard.button("f", "\u{f002}  Find file", "<cmd>Telescope find_files<cr>"),
        dashboard.button("n", "\u{f15b}  New file", "<cmd>enew<cr>"),
        dashboard.button("r", "\u{f1da}  Recent files", "<cmd>Telescope oldfiles<cr>"),
        dashboard.button("g", "\u{f0b0}  Live grep", "<cmd>Telescope live_grep<cr>"),
        dashboard.button("c", "\u{f013}  Config", open_config),
        dashboard.button("l", "\u{f0e7}  Lazy", "<cmd>Lazy<cr>"),
        dashboard.button("q", "\u{f011}  Quit", "<cmd>qa<cr>"),
      }

      alpha.setup(dashboard.config)
    end,
  },

  -- indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      indent = { char = "│", highlight = "IblIndent" },
      scope = {
        char = "│",
        highlight = "IblScope",
        show_start = false,
        show_end = false,
      },
    },
  },

  -- keybinding hints
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      delay = 300,
      spec = {
        { "<leader>f", group = "find" },
        { "<leader>b", group = "buffer" },
        { "<leader>c", group = "code" },
        { "<leader>g", group = "git" },
        { "<leader>u", group = "ui" },
      },
    },
  },
}
