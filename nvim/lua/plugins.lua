-- ~/.config/nvim/lua/plugins.lua
vim.pack.add({
  -- Colorscheme
  { src = "https://github.com/folke/tokyonight.nvim" },

  -- Syntax & treesitter
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main", build = ":TSUpdate", lazy = false },

  -- LSP
  { src = "https://github.com/neovim/nvim-lspconfig" },
  { src = "https://github.com/mason-org/mason.nvim" },           -- install LSP servers
  { src = "https://github.com/mason-org/mason-lspconfig.nvim" },

  -- Completion
  { src = "https://github.com/saghen/blink.lib" },               -- modern, fast completion
  { src = "https://github.com/saghen/blink.cmp" },               -- modern, fast completion

  -- Fuzzy finding
  { src = "https://github.com/ibhagwan/fzf-lua" },

  -- Git
  { src = "https://github.com/tpope/vim-fugitive" },

  -- Statusline
  { src = "https://github.com/nvim-lualine/lualine.nvim" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },

  -- C++ specific
  { src = "https://github.com/p00f/clangd_extensions.nvim" },    -- clangd extras (inlay hints, AST view)
})

-- Colorscheme
vim.cmd.colorscheme("tokyonight-night")

-- Treesitter: enable C++ parser + highlighting
require("nvim-treesitter").setup({})

require("nvim-treesitter").install({"c", "cpp", "cmake", "lua", "bash" }):wait(60000)

-- blink.cmp (completion)
require("blink.cmp").build():wait(60000)
require("blink.cmp").setup({})

-- fzf-lua
require("fzf-lua").setup({})

-- lualine
require("lualine").setup({ options = { theme = "tokyonight" } })
