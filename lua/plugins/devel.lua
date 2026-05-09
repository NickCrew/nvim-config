-- My custom plugins
--

local plugin_dir = vim.fn.stdpath("config") .. "/lua/plugins"

return {
  {
    dir = plugin_dir .. "/lstoggle",
    lazy = true,
    cmd = { "ToggleLocList", "ToggleQFList" },
    config = function()
      require("lstoggle")
    end,
  },
  {
    dir = plugin_dir .. "/makebro",
    lazy = true,
    cmd = "Makebro",
    config = function()
      require("makebro")
    end,
  },
  {
    dir = plugin_dir .. "/techwriting",
    lazy = true,
    ft = "asciidoc",
    config = function()
      require("techwriting")
    end,
  },
}
