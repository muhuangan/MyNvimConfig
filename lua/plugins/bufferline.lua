-- 标签页
return {
    "akinsho/bufferline.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    opts = {
        options = {
            diagnostics = "nvim_lsp",
            diagnostics_indicator = function(_, _, diagnostics_dict, _)
                local indicator = " "
                for level, number in pairs(diagnostics_dict) do
                    local symbol
                    if level == "error" then
                        symbol = " "
                    elseif level == "warning" then
                        symbol = " "
                    else
                        symbol = " "
                    end
                    indicator = indicator .. number .. symbol
                end
                return indicator
            end
        }
    }
    ,
    keys = {
        -- LazyVim 风格：buffer 导航与操作
        { "<S-h>",      "<cmd>BufferLineCyclePrev<cr>",          desc = "Prev Buffer" },
        { "<S-l>",      "<cmd>BufferLineCycleNext<cr>",          desc = "Next Buffer" },
        { "[b",         "<cmd>BufferLineCyclePrev<cr>",          desc = "Prev Buffer" },
        { "]b",         "<cmd>BufferLineCycleNext<cr>",          desc = "Next Buffer" },
        { "<leader>bb", "<cmd>e #<cr>",                          desc = "Switch to Other Buffer" },
        { "<leader>bd", "<cmd>bdelete<cr>",                      desc = "Delete Buffer" },
        { "<leader>bo", function() Snacks.bufdelete.other() end, desc = "Delete Other Buffers" },
        { "<leader>bp", "<cmd>BufferLinePick<cr>",               desc = "Pick Buffer" },

        -- 保留原有快速切换
        { "<leader>h",  "<cmd>BufferLineCyclePrev<cr>",          silent = true,                  desc = "Prev Buffer" },
        { "<leader>l",  "<cmd>BufferLineCycleNext<cr>",          silent = true,                  desc = "Next Buffer" },
    },
    lazy = false,
}
