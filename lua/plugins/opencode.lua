-- OpenCode 集成：main 分支支持 OpenCode v2，tag 版(v1.0.2)只支持 OpenCode v1
-- 键位统一放在 <leader>a（AI）组，不占用 LSP 使用的 g 前缀
local opencode_cmd = "opencode"

local function terminal_opts(enter)
    return {
        win = {
            position = "right",
            enter = enter,
            width = 0.38,
        },
    }
end

local function toggle_terminal()
    -- focus() 会把已隐藏的终端重新 show + focus；只有当前已聚焦时才隐藏。
    -- 用 toggle() 在终端窗口不属于当前 tab 时可能看不到变化。
    require("snacks.terminal").focus(opencode_cmd, terminal_opts(true))
end

return {
    {
        "NickvanDyke/opencode.nvim",
        branch = "main",
        event = "VeryLazy",
        config = function()
            vim.g.opencode_opts = {
                server = {
                    -- 未发现已运行的 daemon 时，在右侧开一个 OpenCode 终端，不抢焦点
                    start = function()
                        require("snacks.terminal").open(opencode_cmd, terminal_opts(false))
                    end,
                },
            }

            vim.keymap.set({ "n", "x" }, "<leader>aa", function()
                require("opencode").ask("@this: ")
            end, { desc = "Ask OpenCode" })

            vim.keymap.set({ "n", "x" }, "<leader>as", function()
                require("opencode").select()
            end, { desc = "Select OpenCode Action" })

            -- 普通模式后接文本对象，可视模式直接发送选区
            vim.keymap.set({ "n", "x" }, "<leader>ar", function()
                return require("opencode").operator("@this")
            end, { expr = true, desc = "Send Range to OpenCode" })

            vim.keymap.set("n", "<leader>al", function()
                return require("opencode").operator("@this") .. "_"
            end, { expr = true, desc = "Send Line to OpenCode" })

            -- 右侧 OpenCode 终端：普通模式与终端内都能切换
            vim.keymap.set("n", "<leader>at", toggle_terminal, { desc = "Toggle OpenCode Terminal" })
            vim.keymap.set({ "n", "t" }, "<C-.>", toggle_terminal, { desc = "Toggle OpenCode Terminal" })

            -- agent 开始执行时把终端显示出来（仍不抢焦点）
            vim.api.nvim_create_autocmd("User", {
                pattern = "OpencodeEvent:session.execution.started",
                callback = function()
                    local win = require("snacks.terminal").get(opencode_cmd, { create = false })
                    if win then
                        win:show()
                    end
                end,
            })
        end,
    },
}
