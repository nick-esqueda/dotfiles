-- Configuration guide/info: https://www.youtube.com/watch?v=MpnjYb-t12A
-- Docs: https://github.com/nvim-treesitter/nvim-treesitter?tab=readme-ov-file
-- NOTE: this is the `main` branch rewrite of nvim-treesitter. The old
-- `require('nvim-treesitter.configs').setup {}` API no longer exists.
-- Requires the `tree-sitter` CLI and a C compiler to build parsers.

vim.wo.foldmethod = 'expr'
vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.opt.foldlevel = 99
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- this plugin does not support lazy-loading
    build = ":TSUpdate",
    config = function()
        -- A list of parser names to install (no-op if already installed)
        require('nvim-treesitter').install { "c", "lua", "vim", "vimdoc", "query", "markdown", "markdown_inline" }

        -- Highlighting is provided by Neovim itself; start it for any filetype with an installed parser
        vim.api.nvim_create_autocmd('FileType', {
          callback = function(args)
            -- disable slow treesitter highlight for large files
            local max_filesize = 100 * 1024 -- 100 KB
            local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(args.buf))
            if ok and stats and stats.size > max_filesize then
                return
            end
            -- pcall: silently skip filetypes that have no parser installed
            pcall(vim.treesitter.start, args.buf)
          end,
        })
    end,
  }
}
