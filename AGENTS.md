# AGENTS.md

This file provides guidance to Qoder (qoder.com) when working with code in this repository.

## 项目概述

这是一个 **AstroNvim v5** 用户配置——基于 lazy.nvim 插件管理器的 Neovim 发行版，用作个人 Neovim IDE 环境。

## 代码架构

### 目录结构

```
init.lua              # 引导文件：安装 lazy.nvim，加载 lazy_setup 和 polish
lua/
  lazy_setup.lua      # lazy.nvim 主配置，导入 AstroNvim 核心和插件
  community.lua       # 社区插件（astroimports）— 当前为空
  polish.lua          # 安装后的 Lua 调整 — 当前已禁用
  plugins/
    astrocore.lua     # 核心设置：快捷键、vim 选项、功能、诊断
    astrolsp.lua      # LSP 配置：格式化、服务器、处理器 — 当前已禁用
    astroui.lua       # UI 定制：主题（catppuccin）、高亮、图标
    catppuccin.lua    # Catppuccin 主题配置（mocha 风格）
    mason.lua         # Mason 工具安装器配置 — 当前已禁用
    none-ls.lua       # None-ls 源（格式化器/检查器）— 当前已禁用
    telescope.lua     # Telescope 模糊查找器配置
    treesitter.lua    # Treesitter 解析器：lua, vim, typescript, tsx, python
    user.lua          # 自定义插件和覆盖 — 当前已禁用
```

### 关键配置文件

- **`.stylua.toml`** — StyLua 格式化器：120 列宽，2 空格缩进，双引号，不折叠
- **`selene.toml`** — Selene 检查器：使用 `neovim` 标准，规则较宽松
- **`neovim.yml`** — Selene 全局变量：定义 `vim` 为 any 类型
- **`.neoconf.json`** — NeoConf 设置，用于 LuaLS 集成
- **`.luarc.json`** — 禁用 Lua format.enable（由 StyLua 处理格式化）

### 插件加载模式

文件顶部使用 `if true then return {} end` 来禁用插件。要启用某个插件文件，删除或注释掉该守卫行即可。

## 快捷键映射

- **Leader 键**：空格
- **LocalLeader 键**：逗号
- `<leader>tt` — 切换终端
- `]b` / `[b` — 切换缓冲区标签
- `<Leader>bd` — 从标签栏关闭缓冲区

## 开发命令

### 检查 Lua 代码
```bash
selene lua/
```

### 格式化 Lua 代码
```bash
stylua lua/
```

### 启动 Neovim
```bash
nvim
```

### Neovim 内部命令
- `:Lazy` — 打开 lazy.nvim 插件管理器
- `:Lazy update` — 更新插件
- `:LspInstall <server>` — 安装语言服务器（如 `:LspInstall lua_ls`）
- `:Mason` — 打开 Mason 包管理器
- `:TSInstall <lang>` — 安装 treesitter 解析器
- `:checkhealth` — 运行 Neovim 健康检查
- `:Telescope` — 打开 telescope 模糊查找器

## 重要说明

1. **AstroNvim v5** 是基础框架 — 配置模式请参考 AstroNvim 文档
2. **lazy.nvim** 使用 LazySpec 格式管理所有插件
3. 许多插件配置文件**默认禁用**（由 `if true then return {} end` 守卫）
4. 当前激活的配置文件：`astrocore.lua`、`astroui.lua`、`catppuccin.lua`、`telescope.lua`、`treesitter.lua`
5. 主题为 **catppuccin mocha**，为注释和关键词添加了自定义斜体高亮
6. Treesitter 解析器已启用：lua、vim、typescript、tsx、python
