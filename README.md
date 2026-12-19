# MyNvimConfig

基于 lazy.nvim 的个人 Neovim 配置，主要用于 C/C++ 嵌入式开发（STM32、CMake），同时覆盖 Lua 与 Markdown。

## 依赖

配置本身只依赖插件，以下外部程序由系统提供，通过 `PATH` 解析：

| 用途             | 程序                                        |
| ---------------- | ------------------------------------------- |
| 搜索 / 文件      | `rg`、`fd`                                  |
| LSP              | `clangd`、`lua-language-server`、`marksman` |
| 格式化           | `clang-format`、`prettier`                  |
| 构建             | `cmake`、`gcc`                              |
| 图片渲染（可选） | `magick`                                    |

`snacks.image` 的终端内联图片需要支持 Kitty 图形协议的终端。

## 目录结构

```
.
├── init.lua                  # 入口：basic / lazy / keymap
├── lazy-lock.json            # 插件版本锁定
└── lua
    ├── config
    │   ├── basic.lua         # 编辑器基础选项
    │   ├── lazy.lua          # lazy.nvim 引导与 leader 设置
    │   └── keymap.lua        # 全局键位
    └── plugins
        ├── autopairs.lua
        ├── blink-cmp.lua
        ├── bufferline.lua
        ├── catppuccin.lua
        ├── cmake-tools.lua
        ├── copilot.lua
        ├── gitsigns.lua
        ├── lsp.lua
        ├── lualine.lua
        ├── neogen.lua
        ├── opencode.lua
        ├── nvim-surround.lua
        ├── nvim-treesitter.lua
        ├── render-markdown.lua
        ├── snacks.lua
        ├── trouble.lua
        └── which-key.lua
```

## 编辑器

- 行号、相对行号、cursorline
- 4 空格缩进，Tab 转空格
- `ignorecase` + `smartcase`，不保留搜索高亮
- `*.h` 按 C 解析，不按 C++
- 系统剪贴板：`clipboard=unnamedplus`
- Leader 为空格，localleader 为反斜杠

## 补全与语法

- `blink.cmp`：默认补全源为 lsp、path、snippets、buffer、copilot，`super-tab` 键位，文档自动弹出，不显示补全虚影
- 命令行补全按上下文取源：`/` `?` 用 buffer，`:` 用 cmdline
- 模糊匹配使用 Rust 实现
- `nvim-treesitter` main 分支，内置 `c`、`lua` 解析器，高亮由 Neovim 核心按文件类型启动
- 主题 `catppuccin-mocha`

## Copilot

- `copilot.lua`：Copilot Language Server 客户端，`InsertEnter` 时加载，命令 `:Copilot`
- `blink-copilot`：`blink.cmp` 的 `copilot` 补全源，`score_offset = 100`，异步返回，每次最多 1 条候选
- 关闭 `copilot.lua` 自带的 suggestion 与 panel，也关闭 `blink.cmp` 的 ghost_text；候选只在 `blink.cmp` 菜单里展示，沿用 `super-tab` 键位接受。这样只有一条请求链，不重复消耗 Copilot 补全额度
- 对 `markdown`、`gitcommit`、`gitrebase` 启用，`yaml`、`help` 保持默认关闭
- `lualine` 显示 Copilot 状态：未启动时不显示，警告时显示 `Copilot!`
- 命令：`:Copilot auth` 登录，`:Copilot status` 查看状态，`:Copilot enable` / `:Copilot disable` 全局开关，`:Copilot toggle` 当前缓冲区挂载或卸下

## OpenCode

- `NickvanDyke/opencode.nvim` 锁定 `main` 分支：tag 版 v1.0.2 只支持 OpenCode v1，main 支持 OpenCode v2（本机为 v2.5.1）
- 自动发现本机正在运行的 OpenCode daemon，无需在 nvim 内启动服务；支持指定远端 server
- 右侧可开一个 OpenCode 终端作为侧边栏（OpenCode 自带 TUI，不是自定义聊天面板）：`<leader>at` 或终端内 `<C-.>` 切换；agent 开始执行时自动显示但不抢焦点；未发现 daemon 时自动在该终端启动
- 上下文占位符：`@this`（选区或光标）、`@buffer`、`@buffers`、`@diagnostics`、`@visible` 等；OpenCode 从磁盘读取文件，发送前先保存
- `VeryLazy` 加载，不拖慢启动
- 内置提示词：`diagnostics`、`document`、`explain`、`fix`、`implement`、`optimize`、`review`、`test`

## LSP 与格式化

- `clangd`、`lua_ls`、`marksman`，全部使用系统二进制
- 诊断以 virtual text 显示，插入模式下更新
- 附加客户端时开启 inlay hints 并注册缓冲区内键位
- 非文件缓冲区（`buftype` 非空或 URI 不是 `file://`）不附加 LSP 客户端
- `conform.nvim`：C 用 `clang-format`，Markdown 用 `prettier`；不自动保存格式化，由 `<leader>cf` 手动触发并写入

## 文件、搜索与导航

- `snacks.nvim`：picker、explorer、terminal、notifier、input、scratch、indent、words、bigfile、quickfile、image
- picker 的 projects 源指向 `~/Projects`
- `snacks.explorer` 接管 netrw
- `snacks.image` 在 Markdown、HTML 中内联图片，依赖 `magick` 转换
- `trouble.nvim`：诊断、符号、LSP 引用、quickfix、loclist
- `which-key.nvim`：`<leader>` 分组提示

## Git

- `gitsigns.nvim`：hunk 导航、暂存、重置、撤销暂存、预览、blame、diff
- `snacks.lazygit`：调用系统 `lazygit`，在 Neovim 内打开 Git TUI（状态、暂存、提交、分支、rebase、log 等）

## 界面

- `bufferline.nvim`：标签页，按 LSP 诊断分级显示数量
- `lualine.nvim`：状态栏，主题跟随 colorscheme，显示分支、diff、文件大小、编码、文件类型

## Markdown

- `render-markdown.nvim` 渲染标题、列表、表格、代码块、链接、callout
- 标题不带图标和 signcolumn，整行只染色不画背景，颜色取自主题的 `@markup.heading.N.markdown`
- LaTeX 公式渲染关闭

## 嵌入式开发

- `cmake-tools.nvim`：生成、构建、运行、调试，切换 kit、target、preset、build dir，构建目录为 `build`，运行器为底部横向终端
- `neogen`：Doxygen 注释，C 类型注释取 `type_definition` 中最后一个 `type_identifier` 作为名称；片段引擎为 `vim.snippet`

## 快捷键

### 全局

| 键位                            | 功能                               |
| ------------------------------- | ---------------------------------- |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | 窗口间移动                         |
| `<leader>j` / `<leader>k`       | 移动到下 / 上窗口                  |
| `<C-s>`                         | 保存（插入、普通、可视、选择模式） |
| `<Esc>`                         | 清除搜索高亮                       |
| `j` / `k`                       | 无 count 时按显示行移动            |
| `<leader>?`                     | 查看当前 buffer 的键位             |

### Buffer

| 键位                      | 功能                   |
| ------------------------- | ---------------------- |
| `<S-h>` / `<S-l>`         | 上一个 / 下一个 buffer |
| `[b` / `]b`               | 上一个 / 下一个 buffer |
| `<leader>h` / `<leader>l` | 上一个 / 下一个 buffer |
| `<leader>bb`              | 切换到另一个 buffer    |
| `<leader>bd`              | 删除当前 buffer        |
| `<leader>bo`              | 删除其他 buffer        |
| `<leader>bp`              | 选择 buffer            |

### 文件与搜索

| 键位                             | 功能                                |
| -------------------------------- | ----------------------------------- |
| `<leader><space>` / `<leader>ff` | 查找文件                            |
| `<leader>t`                      | 智能 picker（buffer / 最近 / 文件） |
| `<leader>fg` / `<leader>sg`      | 实时 grep                           |
| `<leader>fr`                     | 最近文件                            |
| `<leader>fp`                     | 项目（`~/Projects`）                |
| `<leader>fe` / `<leader>o`       | 文件树                              |
| `<leader>fb`                     | buffer 列表                         |
| `<leader>fc`                     | 配置文件                            |
| `<leader>sw`                     | 搜索光标下单词                      |
| `<leader>sd` / `<leader>sD`      | 全局 / 当前 buffer 诊断             |
| `<leader>sq` / `<leader>sl`      | quickfix / loclist                  |

### OpenCode（`<leader>a` 组）

| 键位                   | 功能                                  |
| ---------------------- | ------------------------------------- |
| `<leader>aa`           | 向 OpenCode 提问（带 `@this` 上下文） |
| `<leader>as`           | 选择 OpenCode 功能 / 提示词           |
| `<leader>ar`           | 把选区或后接的文本对象发送给 OpenCode |
| `<leader>al`           | 把当前行发送给 OpenCode               |
| `<leader>at`           | 打开 / 关闭右侧 OpenCode 终端         |
| `<C-.>`（普通 / 终端） | 切换右侧 OpenCode 终端                |

### LSP

| 键位         | 功能            |
| ------------ | --------------- |
| `gd` / `gD`  | 定义 / 声明     |
| `gr`         | 引用            |
| `gI` / `gy`  | 实现 / 类型定义 |
| `K`          | 悬浮文档        |
| `<leader>ca` | code action     |
| `<leader>cr` | 重命名          |
| `<leader>cd` | 当前行诊断      |
| `<leader>cf` | 格式化并保存    |

### 诊断列表

| 键位                        | 功能                    |
| --------------------------- | ----------------------- |
| `<leader>xx` / `<leader>xX` | 全局 / 当前 buffer 诊断 |
| `<leader>cs` / `<leader>cS` | 符号 / LSP 引用         |
| `<leader>xL` / `<leader>xQ` | loclist / quickfix      |

### Git

| 键位                        | 功能                           |
| --------------------------- | ------------------------------ |
| `]c` / `[c`                 | 下一个 / 上一个 hunk           |
| `<leader>gs` / `<leader>gr` | 暂存 / 重置 hunk               |
| `<leader>gS` / `<leader>gR` | 暂存 / 重置整个 buffer         |
| `<leader>gu`                | 撤销暂存                       |
| `<leader>gp`                | 预览 hunk                      |
| `<leader>gb`                | 行 blame                       |
| `<leader>gd` / `<leader>gD` | diff 当前文件 / 与上一版本比较 |
| `<leader>gt`                | 切换行 blame                   |
| `<leader>gg`                | 打开 Lazygit                   |
| `<leader>gf`                | 当前文件 Git 历史（Lazygit）   |
| `<leader>gl`                | Git log（Lazygit）             |

### 注释

| 键位         | 功能     |
| ------------ | -------- |
| `<leader>nf` | 函数注释 |
| `<leader>nt` | 类型注释 |
