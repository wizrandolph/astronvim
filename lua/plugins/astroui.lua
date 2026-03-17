-- function gen_italic_rules() then 
--   local italic_keys = {
--     -- Python
--     "keyword.repeat.python",
--   }
--
--   italic_rules = {}
--   for idx, key in ipairs(italic_keys) do
--     italic_rules[key] = {italic = true}
--   end
--
--   return italic_rules
-- end
--
-- function gen_init() then
--   local init = {}
--   local italic_rules = gen_italic_rules()
--   for k, v in ipairs(italic_rules) do
--     init[k] = v
--   end
--
--   return init
-- end

---@type LazySpec
return {
  "AstroNvim/astroui",
  ---@type AstroUIOpts
  opts = {
    colorscheme = "catppuccin",
    highlights = {
      init = { -- this table overrides highlights in all themes
        Comment = {italic = true},
        Keyword = {italic = true},
        ["@comment"] = {italic = true},
        ["@comment.lua"] = {italic = true},
        ["@comment.python"] = {italic = true},
        ["@comment.typescriptLineComment"] = {italic = true},

        -- TypeScript
        ["@keyword"] = {italic = true},
        ["@keyword.function"] = {italic = true},
        ["@keyword.import"] = {italic = true},
        ["@keyword.export"] = {italic = true},
        ["@keyword.coroutine"] = {italic = true},
        ["@keyword.return"] = {italic = true}, 

        -- python
        ["@keyword.coroutine.python"] = {italic = true},
        ["@keyword.repeat.python"] = {italic = true},
        ["@keyword.operator.python"] = {italic = true}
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
