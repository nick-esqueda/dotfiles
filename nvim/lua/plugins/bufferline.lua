-- Docs: https://github.com/akinsho/bufferline.nvim
-- Requires vim.opt.termguicolors = true (set in init.lua) and a Nerd Font for icons
return {
  'akinsho/bufferline.nvim',
  version = '*',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('bufferline').setup {
      options = {
        -- keep the tabline from drawing over the nvim-tree sidebar
        offsets = {
          {
            filetype = 'NvimTree',
            text = 'File Explorer',
            text_align = 'left',
            separator = true,
          },
        },
      },
    }
  end,
}
