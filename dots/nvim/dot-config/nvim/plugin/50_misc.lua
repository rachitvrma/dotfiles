local add = vim.pack.add
local now_if_args, later = Config.now_if_args, Config.later

-- Use sudo from within of neovim
now_if_args(function()
  add({ "https://github.com/gnsfujiwara/suda.nvim" })
  require("suda").setup()
end)
