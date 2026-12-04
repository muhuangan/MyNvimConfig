-- LSP 与格式化：全部使用系统安装的二进制，不再使用 Mason
return {
    -- 1. LSP：clangd / lua_ls / marksman
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            local capabilities = require("blink.cmp").get_lsp_capabilities()

            -- clangd 不覆盖 cmd，交给 PATH 解析到 /usr/bin/clangd
            vim.lsp.config("clangd", {
                capabilities = capabilities,
            })

            vim.lsp.config("lua_ls", {
                capabilities = capabilities,
                settings = {
                    Lua = {
                        runtime = { version = "LuaJIT" },
                        diagnostics = { globals = { "vim" } },
                        workspace = { library = { vim.env.VIMRUNTIME } },
                    },
                },
            })

            vim.lsp.config("marksman", {
                capabilities = capabilities,
            })

            vim.lsp.enable({ "clangd", "lua_ls", "marksman" })

            vim.diagnostic.config({
                virtual_text = true,
                update_in_insert = true,
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", {}),
                callback = function(ev)
                    local buf = ev.buf
                    -- Neogit/Diffview 等虚拟缓冲区：buftype 非空且 URI 不是 file://，
                    -- clangd 等服务器无法处理，直接断开，避免 -32602 报错
                    if vim.bo[buf].buftype ~= "" or not vim.uri_from_bufnr(buf):match("^file://") then
                        vim.lsp.buf_detach_client(buf, ev.data.client_id)
                        return
                    end
                    vim.lsp.inlay_hint.enable(true, { bufnr = buf })
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = buf })
                    -- <leader>s：优先 conform 格式化，无格式化器时回退到 LSP，然后保存
                    vim.keymap.set("n", "<leader>s", function()
                        require("conform").format({
                            async = false,
                            lsp_fallback = true,
                        })
                        vim.cmd("write")
                    end, { buffer = buf, desc = "Format and save" })
                end,
            })
        end,
    },

    -- 2. 格式化：clang-format / prettier 均来自系统
    {
        "stevearc/conform.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    c = { "clang-format" },
                    markdown = { "prettier" },
                },
                format_on_save = false,
            })
        end,
    },
}
