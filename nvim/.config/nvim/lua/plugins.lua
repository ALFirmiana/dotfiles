-- [[ Mini ]]
require 'plugins.mini'

-- [[ Theme ]]
require 'theme.colorscheme'
require 'theme.statusline'
require 'theme.tabline'
require 'theme.winbar'
require 'theme.smoothcursor'
require 'theme.smearcursor'
require 'theme.starter.astra'
-- require 'theme.starter.classic'
require 'theme.neoscroll'

-- [[ Language tools ]]
require 'plugins.language.lspconfig'
require 'plugins.language.conform'
require 'plugins.language.blink-cmp'
require 'plugins.language.treesitter'
require 'plugins.language.debug'
-- Mason needs the server list and nvim-dap.
require 'plugins.language.mason'
require 'plugins.language.lint'

-- [[ Text and gutter ]]
require 'plugins.style.indentscope'
require 'plugins.style.gitsigns'
require 'plugins.style.todo-comments'
require 'plugins.style.render-markdown'

-- [[ Editor tools ]]
require 'plugins.tools.im'
require 'plugins.tools.neo-tree'
require 'plugins.tools.which-key'
require 'plugins.tools.telescope'
require 'plugins.tools.lastplace'
require 'plugins.tools.autopairs'
-- require 'plugins.tools.guess-indent'

-- [[ AI ]]
-- require 'plugins.ai.codecompanion'
-- require 'plugins.ai.minuet-ai'

-- [[ Custom plugins ]]
-- Register personal and language-specific additions here.
require 'plugins.custom.csvview'

-- vim: ts=2 sts=2 sw=2 et
