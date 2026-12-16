-- 状态栏
return {
    "nvim-lualine/lualine.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    event = "VeryLazy",
    opts = {
        options = {
            theme = "auto",
            component_separators = { left = "", right = "" },
            section_separators = { left = "", right = "" },
        },
        sections = {
            lualine_b = { "branch", "diff" },
            lualine_x = {
                {
                    function()
                        local ok, data = pcall(function()
                            return require("copilot.status").data
                        end)
                        if not ok or not data or not data.status or data.status == "" then
                            return ""
                        end
                        return data.status == "Warning" and "Copilot!" or "Copilot"
                    end,
                    cond = function()
                        local client = package.loaded["copilot.client"]
                        if not client then
                            return false
                        end
                        local ok, lsp = pcall(client.get)
                        return ok and lsp ~= nil
                    end,
                },
                "filesize",
                "encoding",
                "filetype",
            },
        },
    },
}
