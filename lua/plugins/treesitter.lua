-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- Customize Treesitter

---@type LazySpec
return {
  "nvim-treesitter/nvim-treesitter",
  opts = {
    ensure_installed = {
      "lua",
      "vim",
      "typescript",
      "tsx",
      "python"
      -- add more arguments for adding more treesitter parsers
    },
    highlight = {
      enable = true,
      use_languagetree = true,
    },
    auto_install = true,
    sync_install = false,
  },
}
