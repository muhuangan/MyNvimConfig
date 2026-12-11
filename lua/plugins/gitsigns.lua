-- lua/plugins/gitsigns.lua
return {
    "lewis6991/gitsigns.nvim",
    event = "VeryLazy",
    config = function()
        require('gitsigns').setup {
            signs                        = {
                add          = { text = '┃' },
                change       = { text = '┃' },
                delete       = { text = '_' },
                topdelete    = { text = '‾' },
                changedelete = { text = '~' },
                untracked    = { text = '┆' },
            },
            signs_staged                 = {
                add          = { text = '┃' },
                change       = { text = '┃' },
                delete       = { text = '_' },
                topdelete    = { text = '‾' },
                changedelete = { text = '~' },
                untracked    = { text = '┆' },
            },
            signs_staged_enable          = true,
            signcolumn                   = true,  -- Toggle with `:Gitsigns toggle_signs`
            numhl                        = false, -- Toggle with `:Gitsigns toggle_numhl`
            linehl                       = false, -- Toggle with `:Gitsigns toggle_linehl`
            word_diff                    = false, -- Toggle with `:Gitsigns toggle_word_diff`
            watch_gitdir                 = {
                follow_files = true
            },
            auto_attach                  = true,
            attach_to_untracked          = true,
            current_line_blame           = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
            current_line_blame_opts      = {
                virt_text = true,
                virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
                delay = 1000,
                ignore_whitespace = false,
                virt_text_priority = 100,
                use_focus = true,
            },
            current_line_blame_formatter = '<author>, <author_time:%R> - <summary>',
            blame_formatter              = nil, -- Use default
            sign_priority                = 6,
            update_debounce              = 100,
            status_formatter             = nil,   -- Use default
            max_file_length              = 40000, -- Disable if file is longer than this (in lines)
            preview_config               = {
                -- Options passed to nvim_open_win
                style = 'minimal',
                relative = 'cursor',
                row = 0,
                col = 1
            },
        }

        local gs = require('gitsigns')

        -- 导航
        vim.keymap.set('n', ']c', function() gs.next_hunk() end, { desc = 'Next git hunk' })
        vim.keymap.set('n', '[c', function() gs.prev_hunk() end, { desc = 'Prev git hunk' })

        -- LazyVim 风格：<leader>g 为 git 分组
        vim.keymap.set('n', '<leader>gs', gs.stage_hunk, { desc = 'Stage Hunk' })
        vim.keymap.set('n', '<leader>gr', gs.reset_hunk, { desc = 'Reset Hunk' })
        vim.keymap.set('n', '<leader>gS', gs.stage_buffer, { desc = 'Stage Buffer' })
        vim.keymap.set('n', '<leader>gR', gs.reset_buffer, { desc = 'Reset Buffer' })
        vim.keymap.set('n', '<leader>gu', gs.undo_stage_hunk, { desc = 'Undo Stage Hunk' })
        vim.keymap.set('n', '<leader>gp', gs.preview_hunk, { desc = 'Preview Hunk' })
        vim.keymap.set('n', '<leader>gb', function() gs.blame_line({ full = true }) end, { desc = 'Blame Line' })
        vim.keymap.set('n', '<leader>gd', gs.diffthis, { desc = 'Diff This' })
        vim.keymap.set('n', '<leader>gD', function() gs.diffthis('~') end, { desc = 'Diff This ~' })
        vim.keymap.set('n', '<leader>gt', gs.toggle_current_line_blame, { desc = 'Toggle Line Blame' })
    end,
}
