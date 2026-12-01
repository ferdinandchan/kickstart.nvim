-- import the GH helper
local gh = require('custom.utils').gh

--
-- Render Markdown
--
vim.pack.add {
  -- 'https://github.com/nvim-treesitter/nvim-treesitter', -- already added by init.lua
  -- 'https://github.com/nvim-mini/mini.nvim',            -- already added by init.lua -- if you use the mini.nvim suite
  -- 'https://github.com/nvim-mini/mini.icons',        -- if you use standalone mini plugins
  -- 'https://github.com/nvim-tree/nvim-web-devicons', -- if you prefer nvim-web-devicons
  gh 'MeanderingProgrammer/render-markdown.nvim',
}
require('render-markdown').setup {
  -- Only render in normal/command/terminal modes; insert mode shows raw markdown (plugin default, made explicit)
  render_modes = { 'n', 'c', 't' },
  -- Keep rendering the line under the cursor instead of revealing raw markdown there
  anti_conceal = { enabled = false },
}
