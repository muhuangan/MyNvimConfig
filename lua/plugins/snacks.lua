-- picker / explorer / indent / notifier / input / terminal / scratch
return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        picker = {
            enabled = true,
            sources = {
                projects = {
                    dev = { "~/Projects" },
                },
            },
        },
        explorer = {
            enabled = true,
            replace_netrw = true,
        },
        indent = { enabled = true },
        notifier = { enabled = true },
        input = { enabled = true },
        terminal = { enabled = true },
        scratch = { enabled = true },
        words = { enabled = true },
        bigfile = { enabled = true },
        quickfile = { enabled = true },
        -- 终端内联图片：markdown/html 里的图片、LaTeX 公式。
        -- 依赖 ImageMagick（magick）做格式转换，终端需支持 Kitty 图形协议（kitty/ghostty/wezterm）。
        image = {
            enabled = true,
            doc = {
                max_width = 80,
                max_height = 30,
            },
        },
        lazygit = { enabled = true },
    },
    keys = {
        -- file / find
        { "<leader><space>", function() Snacks.picker.files() end,    desc = "Find Files" },
        { "<leader>ff",      function() Snacks.picker.files() end,    desc = "Find Files" },
        { "<leader>t",       function() Snacks.picker.smart() end,    desc = "Smart Picker (buffers/recent/files)" },
        { "<leader>fg",      function() Snacks.picker.grep() end,     desc = "Live Grep" },
        { "<leader>fr",      function() Snacks.picker.recent() end,   desc = "Recent Files" },
        { "<leader>fp",      function() Snacks.picker.projects() end, desc = "Projects" },
        { "<leader>fe",      function() Snacks.explorer() end,        desc = "Explorer" },
        { "<leader>o",       function() Snacks.explorer() end,        desc = "Explorer" },
        { "<leader>fb",      function() Snacks.picker.buffers() end,  desc = "Buffers" },
        {
            "<leader>fc",
            function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end,
            desc = "Find Config File",
        },

        -- search
        { "<leader>sg", function() Snacks.picker.grep() end,               desc = "Grep" },
        { "<leader>sw", function() Snacks.picker.grep_word() end,          desc = "Grep Word",                   mode = { "n", "x" } },
        { "<leader>sd", function() Snacks.picker.diagnostics() end,        desc = "Diagnostics" },
        { "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
        { "<leader>sq", function() Snacks.picker.qflist() end,             desc = "Quickfix" },
        { "<leader>sl", function() Snacks.picker.loclist() end,            desc = "Location List" },

        -- git (lazygit)
        { "<leader>gg", function() Snacks.lazygit() end,                   desc = "Lazygit" },
        { "<leader>gf", function() Snacks.lazygit.log_file() end,          desc = "Lazygit Current File History" },
        { "<leader>gl", function() Snacks.lazygit.log() end,               desc = "Lazygit Log" },
    },
}
