return {
  -- Bridge between mason.nvim and lspconfig. i.e. Can ensure LSPs are installed automatically.
  'williamboman/mason-lspconfig.nvim',

  dependencies = {
    -- Package manager for LSP integrations.
    'williamboman/mason.nvim',

    -- Load the main LSP plugin.
    'neovim/nvim-lspconfig',

    {
      'saghen/blink.cmp',

      -- use a release tag to download pre-built binaries
      version = '1.*',
    },
  },

  config = function()
    require('mason').setup()

    require('mason-lspconfig').setup()

    require('blink.cmp').setup({
      completion = {
        list = {
          selection = {
            preselect = false,
            auto_insert = true,
          }
        }
      },
      keymap = {
        ['<CR>'] = {
          function(cmp)
            if cmp.get_selected_item() then
              return cmp.accept()
            else
              return cmp.select_next()
            end
          end,
          'accept',
          'fallback'
        },
        ['<Tab>'] = { 'show_and_insert_or_accept_single', 'select_next' },
        ['<S-Tab>'] = { 'show_and_insert_or_accept_single', 'select_prev' },
      }
    })

    -- Go to definition.
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { noremap = true, silent = true })

    -- Open the error popup after hovering for 250ms.
    vim.opt.updatetime = 250
    vim.cmd [[autocmd! CursorHold,CursorHoldI * lua vim.diagnostic.open_float(nil, {focus=false, scope="cursor"})]]

    -- Open all errors in file.
    vim.keymap.set('n', '<space>q', vim.diagnostic.setloclist, { noremap = true, silent = true })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = {
            version = "LuaJIT",
          },
          diagnostics = {
            globals = {
              "vim",
              "require",
            },
          },
          workspace = {
            library = vim.api.nvim_get_runtime_file("", true),
          },
          telemetry = {
            enable = false,
          },
        },
      },
    })

    vim.lsp.config('jsonls', {
      settings = {
        json = {
          schemas = {
            {
              description = 'TypeScript compiler configuration file',
              fileMatch = { 'tsconfig.json', 'tsconfig.*.json' },
              url = 'http://json.schemastore.org/tsconfig'
            },
            {
              description = 'Node.js package.json file',
              fileMatch = { 'package.json' },
              url = 'https://json.schemastore.org/package.json'
            },
          }
        }
      }
    })
  end
}
