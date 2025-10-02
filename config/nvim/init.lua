-- Bootstrap lazy.nvim plugin manager
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Configure plugins
require("lazy").setup({
  -- LSP Configuration
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      require("mason").setup()
      require("mason-lspconfig").setup({
        ensure_installed = { "pyright", "lua_ls", "gopls", "rust_analyzer", "clangd", "ts_ls" },
        automatic_installation = true,
      })

      local lspconfig = require("lspconfig")
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      -- Configure language servers
      local servers = { "pyright", "lua_ls", "gopls", "rust_analyzer", "clangd", "ts_ls" }
      for _, lsp in ipairs(servers) do
        vim.lsp.config[lsp] = { capabilities = capabilities }
      end

      -- LSP keymaps
      vim.keymap.set('n', 'gd', vim.lsp.buf.definition)
      vim.keymap.set('n', 'gr', vim.lsp.buf.references)
      vim.keymap.set('n', 'K', vim.lsp.buf.hover)
      vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename)
      vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action)
    end,
  },

  -- Completion
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp = require('cmp')
      local luasnip = require('luasnip')

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-d>'] = cmp.mapping.scroll_docs(-4),
          ['<C-f>'] = cmp.mapping.scroll_docs(4),
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<CR>'] = cmp.mapping.confirm({ select = true }),
          ['<Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { 'i', 's' }),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' },
          { name = 'luasnip' },
          { name = 'buffer' },
          { name = 'path' },
        }),
      })
    end,
  },

  -- File explorer (replaces bufexplorer functionality)
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("nvim-tree").setup()
      vim.keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>')
    end,
  },

  -- Buffer management
  {
    "akinsho/bufferline.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("bufferline").setup()
    end,
  },

  -- Text alignment (replaces Align plugin)
  {
    "junegunn/vim-easy-align",
    config = function()
      vim.keymap.set('x', 'ga', '<Plug>(EasyAlign)')
      vim.keymap.set('n', 'ga', '<Plug>(EasyAlign)')
    end,
  },

  -- Increment/decrement (replaces VisIncr)
  {
    "monaqa/dial.nvim",
    config = function()
      vim.keymap.set('n', '<C-a>', require("dial.map").inc_normal())
      vim.keymap.set('n', '<C-x>', require("dial.map").dec_normal())
      vim.keymap.set('v', '<C-a>', require("dial.map").inc_visual())
      vim.keymap.set('v', '<C-x>', require("dial.map").dec_visual())
    end,
  },

  -- Indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = function()
      require("ibl").setup()
    end,
  },

  -- Status line
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require('lualine').setup()
    end,
  },

  -- Telescope for fuzzy finding
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require('telescope').setup()
      -- Buffer explorer replacement
      vim.keymap.set('n', '<leader>be', ':Telescope buffers<CR>')
      -- Additional useful telescope mappings
      vim.keymap.set('n', '<leader>ff', ':Telescope find_files<CR>')
      vim.keymap.set('n', '<leader>fg', ':Telescope live_grep<CR>')
    end,
  },
})

-- Basic Neovim settings (converted from init.vim)
vim.opt.mouse = 'a'
vim.opt.number = true
vim.opt.hidden = true
-- Removed deprecated pastetoggle option
vim.opt.ruler = true
vim.opt.showcmd = true
vim.opt.showmatch = true
vim.opt.visualbell = true
vim.opt.errorbells = false

-- Formatting
vim.opt.tabstop = 8
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.textwidth = 0
vim.opt.wrap = true

-- Auto-change directory to current file
vim.api.nvim_create_autocmd({"BufEnter", "BufRead", "BufNewFile"}, {
  pattern = "*",
  command = "lcd %:p:h",
})

-- Custom keymaps (preserving your existing ones)
vim.api.nvim_create_user_command('E', 'edit', {})
vim.api.nvim_create_user_command('W', 'write', {})

-- Custom mappings for external tools (keeping your workflow)
vim.keymap.set('n', ',wt', ':!~/work/shell/wailing_tritespace.py<CR>')
vim.keymap.set('n', ',fs', ':!~/work/shell/format_sql_block.pl<CR>')
vim.keymap.set('n', ',q', ':!~/work/shell/quote.sh<CR>')
vim.keymap.set('n', ',a', ':!~/work/shell/tableize.pl<CR>,wt<CR>')

-- Text surrounding mappings
vim.keymap.set('v', ',(', '<ESC>`>a)<ESC>`<i(<ESC>')
vim.keymap.set('v', ',"', '<ESC>`>a"<ESC>`<i"<ESC>')
vim.keymap.set('v', ",'", "<ESC>`>a'<ESC>`<i'<ESC>")
vim.keymap.set('v', ',{', '<ESC>`>a}<ESC>`<i{<ESC>')
vim.keymap.set('v', ',[', '<ESC>`>a]<ESC>`<i[<ESC>')

-- EasyAlign mappings for your specific use cases
vim.keymap.set('n', ',as', 'gaip*<AS><CR>')  -- Align on AS (SQL)
vim.keymap.set('n', ',a=', 'gaip*=<CR>')     -- Align on equals
vim.keymap.set('n', ',a:', 'gaip*:<CR>')     -- Align on colons

