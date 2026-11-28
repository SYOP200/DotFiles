return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").setup({})

    require("nvim-treesitter").install({
      "lua", "vim", "vimdoc", "bash", "json", "yaml", "toml",
      "markdown", "markdown_inline", "python", "javascript",
      "typescript", "tsx", "html", "css", "c", "rust", "regex", "diff",
    })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
