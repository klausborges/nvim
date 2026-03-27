-- Change this to switch themes: "tokyonight" or "kanagawa"
local theme = "tokyonight"

local themes = {
  tokyonight = { dark = "moon", light = "day" },
  kanagawa = { dark = "wave", light = "lotus" },
}

local function get_macos_appearance()
  local output = vim.fn.system("defaults read -g AppleInterfaceStyle 2>/dev/null")
  return output:find("Dark") and "dark" or "light"
end

local function apply(appearance)
  local t = themes[theme]
  local variant = appearance == "dark" and t.dark or t.light
  if theme == "tokyonight" then
    require("tokyonight").setup({ style = variant })
    vim.cmd.colorscheme("tokyonight")
  elseif theme == "kanagawa" then
    vim.cmd.colorscheme("kanagawa-" .. variant)
  end
end

local function setup_adaptive()
  local appearance = "dark"
  if vim.fn.has("mac") == 1 then
    appearance = get_macos_appearance()
  end
  apply(appearance)

  -- Method 1: FocusGained polling (active)
  local term = vim.env.TERM_PROGRAM
  if vim.fn.has("mac") == 1 and (term == "ghostty" or term == "WezTerm") then
    vim.api.nvim_create_autocmd("FocusGained", {
      group = vim.api.nvim_create_augroup("user-theme-sync", { clear = true }),
      callback = function()
        apply(get_macos_appearance())
      end,
    })
  end

  -- Method 2: OSC 11 / mode 2031 (event-driven, no polling)
  -- Requires Ghostty config: theme = light:YourLight,dark:YourDark
  -- Uncomment below and remove Method 1 once Ghostty is configured.
  --
  -- vim.api.nvim_create_autocmd("OptionSet", {
  --   pattern = "background",
  --   group = vim.api.nvim_create_augroup("user-theme-sync", { clear = true }),
  --   callback = function()
  --     apply(vim.o.background)
  --   end,
  -- })
end

return {
  {
    "folke/tokyonight.nvim",
    lazy = theme ~= "tokyonight",
    priority = 1000,
    config = theme == "tokyonight" and setup_adaptive or nil,
  },
  {
    "rebelot/kanagawa.nvim",
    lazy = theme ~= "kanagawa",
    priority = 1000,
    config = theme == "kanagawa" and setup_adaptive or nil,
  },
}
