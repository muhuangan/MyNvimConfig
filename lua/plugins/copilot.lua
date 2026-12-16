-- GitHub Copilot：copilot.lua 提供 LSP 后端，补全候选由 blink.cmp 的 copilot 源展示
return {
    {
        "zbirenbaum/copilot.lua",
        cmd = "Copilot",
        event = "InsertEnter",
        opts = {
            -- 统一由 blink.cmp 菜单展示候选，不启用内置幽灵文本与面板
            suggestion = { enabled = false },
            panel = { enabled = false },
            filetypes = {
                markdown = true,
                gitcommit = true,
                gitrebase = true,
            },
        },
    },
}
