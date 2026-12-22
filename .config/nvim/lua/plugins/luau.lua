-- lua/plugins/luau.lua
return {
  {
    "lopi-py/luau-lsp.nvim",
    opts = {
      platform = { type = "roblox" },
      sourcemap = { enabled = true, autogenerate = true },
    },
  },
}
