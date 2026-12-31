local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'olimorris/codecompanion.nvim',
  gh 'nvim-lua/plenary.nvim',
  gh 'nvim-treesitter/nvim-treesitter',
  gh 'MeanderingProgrammer/render-markdown.nvim',
}

-- Set the working directory with :cd before starting a dsh chat.
require('codecompanion').setup {
  adapters = {
    acp = {
      dsh = {
        name = 'dsh',
        formatted_name = 'DeepSeek Harness',
        type = 'acp',
        roles = { llm = 'assistant', user = 'user' },
        opts = { vision = true },

        commands = {
          default = { 'dsh', '--profile', 'acp' },
        },

        defaults = {
          -- ACP requires an array even when no MCP servers are configured.
          mcpServers = {},
          -- Allow time for dsh to start on the first session.
          timeout = 60000,
          session_config_options = {
            -- Use a JSON provider/model pair. dsh silently ignores bare model IDs.
            model = '["deepseek-official","deepseek-flash"]',
            thought_level = 'high',
          },
        },

        -- ACP initialization requires the protocol version.
        parameters = {
          protocolVersion = 1,
          clientInfo = {
            name = 'CodeCompanion.nvim',
            version = '1.0.0',
          },
        },

        handlers = {
          request = {
            -- ACP agents receive their user messages as a flat list of blocks
            build_messages = require('codecompanion.adapters.acp.helpers').build_messages,
          },
        },
      },
    },
  },
  interactions = {
    chat = {
      adapter = 'dsh',
      roles = {
        llm = function(adapter) return '  (' .. adapter.formatted_name .. ')' end,
        user = '  (Me)',
      },
      keymaps = {
        tool_call_details = false,
      },
    },
    inline = { adapter = 'dsh' },
  },
  display = {
    chat = {
      window = {
        layout = 'vertical',
        width = 0.45,
        border = 'rounded',
      },
    },
  },
  prompt_library = {
    markdown = { dirs = { vim.fs.joinpath(vim.fn.stdpath 'config', 'lua/plugins/ai/prompts') } },
  },
  opts = {
    language = 'Chinese',
  },
}

vim.keymap.set('n', '<leader>aa', '<cmd>CodeCompanionChat Toggle<cr>', { desc = 'Toggle AI chat (dsh)' })
vim.keymap.set('n', '<leader>an', '<cmd>CodeCompanionChat<cr>', { desc = 'New AI chat (dsh)' })
vim.keymap.set({ 'n', 'v' }, '<leader>ai', '<cmd>CodeCompanion<cr>', { desc = 'AI inline prompt (dsh)' })
vim.keymap.set('v', '<leader>ae', '<cmd>CodeCompanion /explain-zh<cr>', { desc = 'AI explain code (中文)' })
vim.keymap.set('n', '<leader>ap', '<cmd>CodeCompanionActions<cr>', { desc = 'AI action palette' })

-- vim: ts=2 sts=2 sw=2 et
