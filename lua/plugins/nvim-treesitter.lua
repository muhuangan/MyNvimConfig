-- 语法解析器（nvim-treesitter main 分支）
return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
        -- main 分支没有 config.setup，直接安装解析器
        require("nvim-treesitter").install({ "c", "lua" })

        -- 高亮由 Neovim 核心提供，按文件类型启动
        vim.api.nvim_create_autocmd("FileType", {
            callback = function()
                pcall(vim.treesitter.start)
            end,
        })
    end,
}
