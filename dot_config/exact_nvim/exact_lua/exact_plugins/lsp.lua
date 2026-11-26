---@type LazySpec
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Diagnostics in the sign column and on hover (<leader>cd), not at the end of the line
      diagnostics = { virtual_text = false },
      servers = {
        lua_ls = {
          settings = {
            Lua = {
              workspace = { checkThirdParty = false },
              codeLens = { enable = true },
              completion = { callSnippet = "Replace" },
              hint = { enable = true, setType = false, paramType = true },
            },
          },
        },
        cssls = {},
        cssmodules_ls = {},
        -- No LazyVim extra for GraphQL; needs a graphql config (.graphqlrc etc.) in the project
        graphql = {},
        -- Godot: the editor is the server (port 6005), connect only while it is open
        gdscript = { mason = false },
      },
    },
  },
}
