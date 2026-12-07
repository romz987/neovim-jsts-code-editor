require("nvchad.configs.lspconfig").defaults()

local servers = {

  -- ─────────────────────────────────────────────────────────────────────────────
  -- · JavaScript / TypeScript LSP серверы
  -- ─────────────────────────────────────────────────────────────────────────────
  ts_ls = {},
  jsonls = {},

  -- ─────────────────────────────────────────────────────────────────────────────
  -- · html / tailwind / css LSP серверы
  -- ─────────────────────────────────────────────────────────────────────────────
  -- cssls = {},
  html = {},
  -- tailwind
  tailwindcss = {},
  -- emmet
  emmet_language_server = {
    -- можно добавить по необходимости: css, sass, scss
    filetypes = { "html", "javascriptreact", "typescriptreact" },
    init_options = {
      ---@type table<string, string>
      includeLanguages = {},
      --- @type string[]
      excludeLanguages = {},
      --- @type string[]
      extensionsPath = {},
      --- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/preferences/)
      preferences = {},
      --- @type boolean Defaults to `true`
      showAbbreviationSuggestions = true,
      --- @type "always" | "never" Defaults to `"always"`
      showExpandedAbbreviation = "always",
      --- @type boolean Defaults to `false`
      showSuggestionsAsSnippets = false,
      --- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/syntax-profiles/)
      syntaxProfiles = {},
      --- @type table<string, string> [Emmet Docs](https://docs.emmet.io/customization/snippets/#variables)
      variables = {},
    },
  },

  -- ─────────────────────────────────────────────────────────────────────────────
  -- · yaml и topl LSP серверы
  -- ─────────────────────────────────────────────────────────────────────────────
  yamlls = {
    filetypes = { "yaml", "yaml.docker-compose" },
  },
  taplo = {},

  -- ─────────────────────────────────────────────────────────────────────────────
  -- · Docker LSP сервер
  -- ─────────────────────────────────────────────────────────────────────────────
  docker_language_server = {},
}

for name, opts in pairs(servers) do
  vim.lsp.config(name, opts) -- nvim v0.11.0 or above required
  vim.lsp.enable(name) -- nvim v0.11.0 or above required
end

-- read :h vim.lsp.config for changing options of lsp servers
