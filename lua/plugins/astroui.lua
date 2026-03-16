---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    colorscheme = "catppuccin",
    highlights = {
      init = { -- this table overrides highlights in all themes
        Comment = {italic = true},
        ["@comment"] = {italic = true},
        ["@comment.lua"] = {italic = true},
        ["@comment.python"] = {italic = true},
        ["@comment.typescriptLineComment"] = {italic = true},

        -- TypeScript
        ["@keyword"] = {italic = true},
        ["@keyword.function"] = {italic = true},
        ["@keyword.import"] = {italic = true},
        ["@keyword.export"] = {italic = true},
      },
      catppuccin = { -- a table of overrides/changes when applying the catppuccin theme
        -- Normal = { bg = "#000000" },
      },
    },
    -- Icons can be configured throughout the interface
    icons = {
      -- configure the loading of the lsp in the status line
      LSPLoading1 = "⠋",
      LSPLoading2 = "⠙",
      LSPLoading3 = "⠹",
      LSPLoading4 = "⠸",
      LSPLoading5 = "⠼",
      LSPLoading6 = "⠴",
      LSPLoading7 = "⠦",
      LSPLoading8 = "⠧",
      LSPLoading9 = "⠇",
      LSPLoading10 = "⠏",
    },
  },
}
