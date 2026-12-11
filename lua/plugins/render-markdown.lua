-- Markdown 缓冲区渲染：标题 / 列表 / 表格 / 代码块 / 链接 / callout
-- 公式渲染暂未启用：需要 utftex（libtexprintf）和 tree-sitter 的 latex parser
--
-- 标题样式参考 LazyVim：去掉行内图标和 signcolumn 图标。
-- 默认的 backgrounds 指向 DiffText/DiffAdd/DiffChange/DiffDelete 等高亮组，
-- 会画成红绿黄蓝的通栏色块。这里改为直接引用主题的标题高亮组：
-- 整行只染色不画背景，颜色随主题变化，层级仍由 @markup.heading.N 区分。
-- 注意不能用 "Normal"：该组会覆盖整行文字的 foreground，导致标题变成普通文字色。
-- 想恢复色带，把 backgrounds 换回 RenderMarkdownH1Bg..H6Bg 即可。
return {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        latex = { enabled = false },
        heading = {
            icons = {},
            sign = false,
            width = "block",
            left_pad = 1,
            right_pad = 1,
            backgrounds = {
                "@markup.heading.1.markdown",
                "@markup.heading.2.markdown",
                "@markup.heading.3.markdown",
                "@markup.heading.4.markdown",
                "@markup.heading.5.markdown",
                "@markup.heading.6.markdown",
            },
        },
    },
}
