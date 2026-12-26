# Neovim JavaScript / TypeScript Code Editor

Гайд рассчитан на Neovim версии 0.12+.  

Это пошаговая инструкция по сборке полноценного JavaScript / TypeScript Code Editor  
на базе Neovim 0.12+ и конфигурационного фреймворка NvChad.
Проект состоит из пяти основных этапов:

1.  Установка и настройка NvChad
    
2.  Установка инструментов разработчика (LSP, линтер, форматтер)
    
3.  Установка дополнительных плагинов
    
4.  Установка и настройка отладчика
    
5.  Настройка Husky + lint-staged pre-commit pipeline (ESLint)
  
А также включает подборку полезных и функциональных плагинов для повседневной работы.

В директории `config` расположен пример конфигурации с подробными комментариями, 
созданный в соответствии с этим гайдом.

## Содержание

*   [Часть 1: Установка и настройка NvChad](#%D1%87%D0%B0%D1%81%D1%82%D1%8C-1-%D1%83%D1%81%D1%82%D0%B0%D0%BD%D0%BE%D0%B2%D0%BA%D0%B0-%D0%B8-%D0%BD%D0%B0%D1%81%D1%82%D1%80%D0%BE%D0%B9%D0%BA%D0%B0-nvchad)
    *   [Установка NvChad](#%D1%83%D1%81%D1%82%D0%B0%D0%BD%D0%BE%D0%B2%D0%BA%D0%B0-nvchad)
        
    *   [Структура файлов NvChad](#%D1%81%D1%82%D1%80%D1%83%D0%BA%D1%82%D1%83%D1%80%D0%B0-%D1%84%D0%B0%D0%B9%D0%BB%D0%BE%D0%B2-nvchad)
        
    *   [Конфигурируем NvChad](#%D0%BA%D0%BE%D0%BD%D1%84%D0%B8%D0%B3%D1%83%D1%80%D0%B8%D1%80%D1%83%D0%B5%D0%BC-nvchad)
        
*   [Часть 2: Установка и настройка инструментов разработчика](#%D1%87%D0%B0%D1%81%D1%82%D1%8C-2-%D1%83%D1%81%D1%82%D0%B0%D0%BD%D0%BE%D0%B2%D0%BA%D0%B0-%D0%B8-%D0%BD%D0%B0%D1%81%D1%82%D1%80%D0%BE%D0%B9%D0%BA%D0%B0-%D0%B8%D0%BD%D1%81%D1%82%D1%80%D1%83%D0%BC%D0%B5%D0%BD%D1%82%D0%BE%D0%B2-%D1%80%D0%B0%D0%B7%D1%80%D0%B0%D0%B1%D0%BE%D1%82%D1%87%D0%B8%D0%BA%D0%B0)
    *   [Treesitter](#treesitter)
        
    *   [LSP-поддержка ts_ls + tsserver](#lsp-%D0%BF%D0%BE%D0%B4%D0%B4%D0%B5%D1%80%D0%B6%D0%BA%D0%B0-ts_ls--tsserver)
        
    *   [Tailwind CSS Language Server](#tailwind-css-language-server)
        
    *   [ESLint](#eslint)
        
    *   [Emmet](#emmet)
        
    *   [Форматирование с Prettier](#%D1%84%D0%BE%D1%80%D0%BC%D0%B0%D1%82%D0%B8%D1%80%D0%BE%D0%B2%D0%B0%D0%BD%D0%B8%D0%B5-%D1%81-prettier)
        
*   [Часть 3: Установка и настройка дополнительных инструментов](#%D1%87%D0%B0%D1%81%D1%82%D1%8C-3-%D1%83%D1%81%D1%82%D0%B0%D0%BD%D0%BE%D0%B2%D0%BA%D0%B0-%D0%B8-%D0%BD%D0%B0%D1%81%D1%82%D1%80%D0%BE%D0%B9%D0%BA%D0%B0-%D0%B4%D0%BE%D0%BF%D0%BE%D0%BB%D0%BD%D0%B8%D1%82%D0%B5%D0%BB%D1%8C%D0%BD%D1%8B%D1%85-%D0%B8%D0%BD%D1%81%D1%82%D1%80%D1%83%D0%BC%D0%B5%D0%BD%D1%82%D0%BE%D0%B2)
    *   [Список дополнительных инструментов](#%D1%81%D0%BF%D0%B8%D1%81%D0%BE%D0%BA-%D0%B4%D0%BE%D0%BF%D0%BE%D0%BB%D0%BD%D0%B8%D1%82%D0%B5%D0%BB%D1%8C%D0%BD%D1%8B%D1%85-%D0%B8%D0%BD%D1%81%D1%82%D1%80%D1%83%D0%BC%D0%B5%D0%BD%D1%82%D0%BE%D0%B2)
        
    *   [Установка](#%D1%83%D1%81%D1%82%D0%B0%D0%BD%D0%BE%D0%B2%D0%BA%D0%B0-2)
        
*   [Часть 4: Установка и настройка отладчика](#%D1%87%D0%B0%D1%81%D1%82%D1%8C-4-%D1%83%D1%81%D1%82%D0%B0%D0%BD%D0%BE%D0%B2%D0%BA%D0%B0-%D0%B8-%D0%BD%D0%B0%D1%81%D1%82%D1%80%D0%BE%D0%B9%D0%BA%D0%B0-%D0%BE%D1%82%D0%BB%D0%B0%D0%B4%D1%87%D0%B8%D0%BA%D0%B0)
    
*   [Часть 5: Husky + lint-staged pre-commit pipeline](#%D1%87%D0%B0%D1%81%D1%82%D1%8C-5-husky--lint-staged-pre-commit-pipeline)
    
*   [Часть 6: Пользовательские сниппеты](#%D1%87%D0%B0%D1%81%D1%82%D1%8C-6-%D0%BF%D0%BE%D0%BB%D1%8C%D0%B7%D0%BE%D0%B2%D0%B0%D1%82%D0%B5%D0%BB%D1%8C%D1%81%D0%BA%D0%B8%D0%B5-%D1%81%D0%BD%D0%B8%D0%BF%D0%BF%D0%B5%D1%82%D1%8B)
    
*   [Полезные плагины](#%D0%BF%D0%BE%D0%BB%D0%B5%D0%B7%D0%BD%D1%8B%D0%B5-%D0%BF%D0%BB%D0%B0%D0%B3%D0%B8%D0%BD%D1%8B)
    
*   [Список использованных материалов](#%D1%81%D0%BF%D0%B8%D1%81%D0%BE%D0%BA-%D0%B8%D1%81%D0%BF%D0%BE%D0%BB%D1%8C%D0%B7%D0%BE%D0%B2%D0%B0%D0%BD%D0%BD%D1%8B%D1%85-%D0%BC%D0%B0%D1%82%D0%B5%D1%80%D0%B8%D0%B0%D0%BB%D0%BE%D0%B2)
    
*   [Приложение 1: Плагины NvChad по умолчанию](#%D0%BF%D1%80%D0%B8%D0%BB%D0%BE%D0%B6%D0%B5%D0%BD%D0%B8%D0%B5-1-%D0%BF%D0%BB%D0%B0%D0%B3%D0%B8%D0%BD%D1%8B-nvchad-%D0%BF%D0%BE-%D1%83%D0%BC%D0%BE%D0%BB%D1%87%D0%B0%D0%BD%D0%B8%D1%8E)
    
*   [Приложение 2: Как работает подсветка синтаксиса](#%D0%BF%D1%80%D0%B8%D0%BB%D0%BE%D0%B6%D0%B5%D0%BD%D0%B8%D0%B5-2-%D0%BA%D0%B0%D0%BA-%D1%80%D0%B0%D0%B1%D0%BE%D1%82%D0%B0%D0%B5%D1%82-%D0%BF%D0%BE%D0%B4%D1%81%D0%B2%D0%B5%D1%82%D0%BA%D0%B0-%D1%81%D0%B8%D0%BD%D1%82%D0%B0%D0%BA%D1%81%D0%B8%D1%81%D0%B0)
    
*   [Приложение 3: Как работает LSP](#%D0%BF%D1%80%D0%B8%D0%BB%D0%BE%D0%B6%D0%B5%D0%BD%D0%B8%D0%B5-3-%D0%BA%D0%B0%D0%BA-%D1%80%D0%B0%D0%B1%D0%BE%D1%82%D0%B0%D0%B5%D1%82-lsp)
    
*   [Приложение 4: Как работает LSP-поддержка JavaScript / TypeScript в Neovim](#%D0%BF%D1%80%D0%B8%D0%BB%D0%BE%D0%B6%D0%B5%D0%BD%D0%B8%D0%B5-4-%D0%BA%D0%B0%D0%BA-%D1%80%D0%B0%D0%B1%D0%BE%D1%82%D0%B0%D0%B5%D1%82-lsp-%D0%BF%D0%BE%D0%B4%D0%B4%D0%B5%D1%80%D0%B6%D0%BA%D0%B0-javascript-typescript-%D0%B2-neovim)
    *   [Как это работает](#%D0%BA%D0%B0%D0%BA-%D1%8D%D1%82%D0%BE-%D1%80%D0%B0%D0%B1%D0%BE%D1%82%D0%B0%D0%B5%D1%82)
        
    *   [Основные возможности предоставляемые ts_ls + tsserver](#%D0%BE%D1%81%D0%BD%D0%BE%D0%B2%D0%BD%D1%8B%D0%B5-%D0%B2%D0%BE%D0%B7%D0%BC%D0%BE%D0%B6%D0%BD%D0%BE%D1%81%D1%82%D0%B8-%D0%BF%D1%80%D0%B5%D0%B4%D0%BE%D1%81%D1%82%D0%B0%D0%B2%D0%BB%D1%8F%D0%B5%D0%BC%D1%8B%D0%B5-ts_ls--tsserver)
        
*   [Приложение 5: Как работает автодополнение](#%D0%BF%D1%80%D0%B8%D0%BB%D0%BE%D0%B6%D0%B5%D0%BD%D0%B8%D0%B5-5-%D0%BA%D0%B0%D0%BA-%D1%80%D0%B0%D0%B1%D0%BE%D1%82%D0%B0%D0%B5%D1%82-%D0%B0%D0%B2%D1%82%D0%BE%D0%B4%D0%BE%D0%BF%D0%BE%D0%BB%D0%BD%D0%B5%D0%BD%D0%B8%D0%B5)
    
*   [Приложение 6: Как работает отладка](#%D0%BF%D1%80%D0%B8%D0%BB%D0%BE%D0%B6%D0%B5%D0%BD%D0%B8%D0%B5-6-%D0%BA%D0%B0%D0%BA-%D1%80%D0%B0%D0%B1%D0%BE%D1%82%D0%B0%D0%B5%D1%82-%D0%BE%D1%82%D0%BB%D0%B0%D0%B4%D0%BA%D0%B0)
    
*   [Советы и хитрости](#%D1%81%D0%BE%D0%B2%D0%B5%D1%82%D1%8B-%D0%B8-%D1%85%D0%B8%D1%82%D1%80%D0%BE%D1%81%D1%82%D0%B8)

    *   [Подсветка строки с курсором](#подсветка-строки-с-курсором)
        
    *   [Корректное определение типов файлов на примере docker-compose](#корректное-определение-типов-файлов-на-примере-docker-compose)
        
    *   [Решение проблемы с надоедливыми HTML-тегами emmet в автодополнении](#решение-проблемы-с-надоедливыми-html-тегами-emmet-в-автодополнении)


## Часть 1: Установка и настройка NvChad

Первичная установка NvChad происходит в соответствии с [официальной документацией](https://nvchad.com/docs/quickstart/install).

### Установка NvChad

Перед установкой необходимо удалить предыдущие конфигурации Neovim и убедиться в наличии следующих зависимостей:

*   `Nerd Font` - требует в качестве шрифтов терминала.
    
*   `Tree-sitter-cli` - требуется для установки парсеров nvim-treesitter.
    
*   `Ripgrep` - для grep-поиска в Telescope.
    
*   `GCC` - для сборки native-расширений.
    

Установка выполняется одной командой:

```
git clone https://github.com/NvChad/starter ~/.config/nvim && nvim
```

### Структура файлов NvChad

После установки файлы NvChad будут распределены по нескольким директориям:
| Директория | Назначение |
| --- | --- |
| `~/.config/nvim/` | Пользовательские конфигурации - основная рабочая директория |
| `~/.local/share/nvim/` | Установленные плагины (Lazy, Mason) |
| `~/.local/state/nvim/` | Файлы состояния: история, undo, swap, логи |

В рамках этого руководства вы будете работать только с файлами конфигурации, расположенными в `~/.config/nvim/`.

### Конфигурируем NvChad

Основной файл конфигурации: `~/.config/nvim/lua/chadrc.lua`
Получить полную справку по его структуре:

```
:h nvui
```

В `chadrc.lua` конфигурируются:

*   Цветовая схема (раздел base46)
    
*   Элементы пользовательского интерфейса:

    *   Стиль окна автодополнения
        
    *   Стиль Telescope
        
    *   Стиль statusline
        
    *   Стиль tabufline

*   Параметры плавающего терминала (раздел term)
    
*   Приветственное окно (nvdash)
    
*   Стиль cheatsheet
    
*   Настройки `colorify.nvim` - отображение образцов цветов в буфере
    
*   Пакеты Mason для автоматической установки
    

`hl_override и hl_add`
Раздел `hl_override` в base46 полностью переопределяет стили для указанных `highlight-групп`.
Раздел `hl_add` - дополняет существующие стили новыми, не заменяя их.
Просмотреть доступные для переопределения группы можно командами:

Получить список стандартных групп:

```vim
:help highlight-groups
```

Получить текущие группы и их стили:

```vim
:hi
```

Получить группу (и другую дополнительную информацию) элемента под курсором:  

```vim
:Inspect
```

После внесения изменений в `chadrc.lua` выполнить для применения конфигурации:

```
:Lazy sync
:MasonInstallAll

```
## Часть 2: Установка и настройка инструментов разработчика

### Treesitter

#### Установка и настройка парсеров

Для установки парсеров добавить в `plugins/init.lua`:

```lua
{
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Список парсеров для установки
      require("nvim-treesitter").install {
        "html",
        "css",
        "bash",
        "javascript",
        "typescript",
        "python",
        "requirements",
        "regex",
        "lua",
        "luap",
        "luau",
        "json",
        "jsonc",
        "markdown",
        "markdown_inline",
        "yaml",
        "toml",
        "dockerfile",
        "git_config",
        "git_rebase",
        "gitattributes",
        "gitcommit",
        "gitignore",
      }
      -- Автоматическое включение подсветки при открытии файла
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
},
```

Просмотр состояния tree-sitter, а также установленных парсеров:

```vim
:checkhealth nvim-treesitter
```

#### Получить информацию о доступных парсерах

Способ 1: Tree-sitter Wiki

[treesitter github page](https://github.com/tree-sitter/tree-sitter/wiki/List-of-parsers)
  
Способ 2: через Telescope

Добавить в `plugins/init.lua -> nvim-treesitter/nvim-treesitter`:  

```lua
-- Показать список всех доступных парсеров через Telescope
vim.api.nvim_create_user_command("TSAvailable", function()
  local ts = require("nvim-treesitter")

  -- Множество установленных парсеров для быстрой проверки
  local installed = {}
  for _, lang in ipairs(ts.get_installed()) do
    installed[lang] = true
  end

  local pickers = require("telescope.pickers")
  local finders = require("telescope.finders")
  local conf = require("telescope.config").values
  local actions = require("telescope.actions")

  pickers.new({}, {
    prompt_title = "Available Tree-sitter Parsers (Read-Only)",
    finder = finders.new_table({
      results = ts.get_available(),
      entry_maker = function(lang)
        local display = installed[lang] and ("✓ " .. lang .. " (installed)") or ("  " .. lang)
        return { value = lang, display = display, ordinal = lang }
      end,
    }),
    sorter = conf.generic_sorter({}),
    attach_mappings = function(prompt_bufnr)
      actions.select_default:replace(function()
        actions.close(prompt_bufnr)
      end)
      return true
    end,
  }):find()
end, { desc = "Browse available Tree-sitter parsers" })
```

Способ 3: через Noice

Добавить в `plugins/init.lua -> nvim-treesitter/nvim-treesitter`:  

```lua
-- Показать список всех доступных парсеров через Noice
vim.api.nvim_create_user_command("TSAvailable", function()
    local ts = require("nvim-treesitter")
    local installed = {}
    for _, lang in ipairs(ts.get_installed()) do
        installed[lang] = true
    end

    local pad = string.rep(" ", 4)
    local lines = { "" }
    for _, lang in ipairs(ts.get_available()) do
        local status = installed[lang] and "✓ " or "  "
        table.insert(lines, pad .. status .. lang)
    end
    table.insert(lines, "")

    vim.notify(table.concat(lines, "\n"), vim.log.levels.INFO, {
        title = "Tree-sitter Parsers",
    })
end, { desc = "Show available Tree-sitter parsers via Noice" })
```

### LSP-поддержка ts_ls + tsserver

`typescript-language-server`  
Неофициальный LSP сервер для работы с JavaScript и TypeScript в Neovim окружении.    
[typescript-language-server github page](https://github.com/typescript-language-server/typescript-language-server)  

#### Как работает ts_ls + tsserver

Подробнее о том, как именно работает LSP-поддержка `ts_ls + tsserver` можно узнать в  
[Приложение 4: Как работает LSP-поддержка JavaScript / TypeScript в Neovim](#%D0%BA%D0%B0%D0%BA-%D1%80%D0%B0%D0%B1%D0%BE%D1%82%D0%B0%D0%B5%D1%82-lsp-%D0%BF%D0%BE%D0%B4%D0%B4%D0%B5%D1%80%D0%B6%D0%BA%D0%B0-javascript-typescript-%D0%B2-neovim)  

#### Установка ts_ls

Добавить в `chadrc.lua`:

```lua
M.mason = {
  pkgs = {
    ...,
    "typescript-language-server"
}
...
```

Выполнить:

```vim
:MasonInstallAll
```

#### Активация ts_ls

Добавить в `configs/lspconfig.lua`:  

```lua
local servers = {
    ...
    ts_ls = {},
}
```

`ts_ls` обычно не требует дополнительной конфигурации и работает из коробки: автодополнение, переходы, диагностика, ссылки.
Всё остальное настраивается в файлах проекта, а не в Neovim.
`ts_ls` автоматически найдет эти файлы в корне проекта, если они существуют:

*   `jsconfig.json` - Файл конфигурации для JavaScript-проектов.
    
*   `tsconfig.json` - Файл конфигурации для TypeScript-проектов.
    

В них можно определять:

*   Опции строгости проверки типов
    
*   Списки файлов и папок, которые `ts_ls` не должен анализировать
    
*   Настройки того, как `ts_ls` ищет модули и разрешает пути импортов
    

#### Дополнительная справка

Справка nvim-lspconfig:

```vim
:help lspconfig
:help lspconfig-all
```

### Tailwind CSS Language Server

`tailwindcss-language-server`  
LSP сервер, который обеспечивает интеллектуальную поддержку Tailwind CSS в Neovim.  
[tailwindcss-language-server github page](https://github.com/tailwindlabs/tailwindcss-intellisense)  

#### Как работает Tailwind Language Server

Tailwind language server определяет источник конфигурации в проекте, строит полный набор доступных классов и на этой основе даёт автодополнение, hover-preview CSS, диагностику и подсказки.
В текущем Tailwind v4 источником конфигурации является css-файл, который содержит импорт `@import "tailwindcss"`.

#### Установка Tailwind Language Server

Добавить в `chadrc.lua`:

```lua
M.mason = {
  pkgs = {
    ...,
    "tailwindcss-language-server"
}
...
```

Выполнить:

```vim
:MasonInstallAll
```

#### Активация Tailwind Language Server

Добавить в `configs/lspconfig.lua`:

```lua
local servers = {
  ...
  tailwindcss = {},
}
```

При обычных обстоятельствах tailwindcss-language-server не нуждается в дополнительной конфигурации.
Конфигурация может потребоваться только если:

*   Используются нестандартные расширения файлов
    
*   Tailwind не может найти входной CSS
    
*   Tailwind определяет не тот конфиг и его нужно переопределить
    

### ESLint

Для отображения диагностики ESLint прямо в буфере Neovim требуются два основных компонента:

*   Плагин `nvim-lint`
    
*   Пакет `eslint_d`
    
`nvim-lint`  
Это асинхронный плагин линтинга для Neovim. Он дополняет встроенную поддержку LSP, то есть запускает 
внешние линтеры и передаёт их результаты в стандартную систему диагностики Neovim (vim.diagnostic).  
[nvim-lint github page](https://github.com/mfussenegger/nvim-lint) 

`eslint_d`  
Это демон-обёртка, устанавливаемый через Mason. Он запускает eslint в фоновом процессе и переиспользует 
его между проверками. eslint_d может использовать как "собственный" eslint, который был установлен как 
его зависимость, так и локальный eslint, установленный в конкретном проекте. По умолчанию eslint_d сначала 
ищет локальный eslint и если не находит, то использует "собственный". Рекомендуется использовать локальный eslint, 
так как версия "собственного" может отставать от актуальной.  
[eslint_d github page](https://github.com/mantoni/eslint_d.js/) 

#### Установка nvim-lint

В файл `plugins/init.lua` добавить следующий конфиг:

```lua
{
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local lint = require("lint")

    -- Привязываем жизненный цикл демона eslint_d к процессу Neovim.
    -- Когда Neovim закрывается, демон завершается вместе с ним,
    -- а не висит в фоне до истечения idle-таймаута.
    vim.env.ESLINT_D_PPID = vim.fn.getpid()

    -- Здесь укажем какой линтер для какого типа файлов запускать
    lint.linters_by_ft = {
      javascript = { "eslint_d" },
      typescript = { "eslint_d" },
      javascriptreact = { "eslint_d" },
      typescriptreact = { "eslint_d" },
    }

    local lint_augroup = vim.api.nvim_create_augroup("nvim_lint", { clear = true })

    -- Запуск линтера после сохранения файла.
    vim.api.nvim_create_autocmd({ "BufWritePost" }, {
      group = lint_augroup,
      callback = function()
        lint.try_lint()
      end,
    })
  end,
}
```

После перезапуска Neovim плагин будет установлен автоматически.

#### Установка eslint_d

Добавить в `chadrc.lua`:

```lua
M.mason = {
  pkgs = {
    ...,
    "eslint_d"
}
...
```

Выполнить:

```vim
:MasonInstallAll
```

### Emmet

Для полноценной работы с возможностями Emmet потребуются два основных компонента:

`emmet_language_server`  
Это LSP-сервер, который предоставляет автодополнение сокращений (div>p, div*2, etc).  
[emmet_language_server github page](https://github.com/olrtg/emmet-language-server)

`nvim-emmet`  
Это плагин, который добавляет функцию "обернуть выделенный текст в тег", дополняя LSP-сервер.  
[nvim-emmet github page](https://github.com/olrtg/nvim-emmet)  

#### Установка emmet_language_server

Устанавливается через Mason.
Добавить в `chadrc.lua`:

```lua
M.mason = {
  pkgs = {
    ...,
    "emmet-language-server"
}
...
```

Выполнить:

```vim
:MasonInstallAll
```

Emmet LSP в связке с `blink.cmp`, который предустановлен в текущей версии NvChad приводит к проблеме с вездесущими надоедливыми HTML-тегами 
в предложениях автодополнения `blink.cmp`. Как решить эту проблему описано здесь:  

[Решение проблемы с надоедливыми HTML-тегами emmet в автодополнении]().

#### Установка nvim-emmet

В файл `plugins/init.lua` добавить следующий конфиг:

```lua
{
    "olrtg/nvim-emmet",
    enabled = true,
    ft = {
      "html",
      "javascript",
      "javascriptreact",
      "typescript",
      "typescriptreact",
    },
    config = function()
      vim.keymap.set({ "n", "v" }, '<leader>me', require('nvim-emmet').wrap_with_abbreviation)
    end
},
```

После перезапуска Neovim плагин будет установлен автоматически.

### Форматирование с Prettier

В форматировании кода участвуют три основных компонента:

1.  Prettier
    
2.  Conform
    
3.  Конфигурационный файл для Prettier
    
`Prettier`  
Это внешний инструмент для форматирования кода, который подключается через плагины-мосты и приводит код к единому стилю по заданным правилам.  
[Prettier web page](https://prettier.io)  

`Conform`  
Это плагин для управления внешними инструментами форматирования - как раз тот самый плагин-мост, который будет управлять Prettier.  
[Conform github page](https://github.com/stevearc/conform.nvim)  

#### Установка Prettier

Устанавливается через Mason.
Добавить в `chadrc.lua`:

```lua
M.mason = {
  pkgs = {
    ...,
    "prettier"
}
...
```

Выполнить:

```vim
:MasonInstallAll
```

#### Настройка Conform

`Conform` предустановлен в NvChad.  
Для того, чтобы он использовал Prettier для форматирования JavaScript и TypeScript файлов в `configs/conform.lua` необходимо добавить следующее:

```lua
local options = {
  formatters_by_ft = {
    ...
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
  },
 ...
}
```

#### Конфигурационный файл для Prettier

Prettier принимает конфигурацию из файла .prettierrc (или .prettierrc.json) в корне проекта.
Пример конфигурации:

```json
{
  "semi": true,
  "trailingComma": "es5",
  "singleQuote": true,
  "printWidth": 80,
  "tabWidth": 2,
  "useTabs": false
}
```

## Часть 3: Установка и настройка дополнительных инструментов

### Список дополнительных инструментов

`json-lsp`  
Это LSP-сервер для JSON в Neovim, который обеспечивает автодополнение, проверку синтаксиса и валидацию по схеме.  
[json-lsp github page](https://github.com/microsoft/vscode-json-languageservice)

`taplo`  
Taplo - LSP-сервер для файлов TOML: автодополнение, диагностика, навигация, форматирование и валидация по JSON-схеме.  
[taplo github page](https://github.com/tamasfe/taplo)

`yaml language server`  
YAML Language Server - LSP-сервер для YAML: автодополнение, диагностика, hover-информация, навигация, форматирование и валидация по схемам.  
[yaml-language-server github page](https://github.com/redhat-developer/yaml-language-server)

`docker language server`  
Инструмент от Docker для работы с Dockerfile и Bake.  
Работает как LSP-сервер, предоставляет: автодополнение, диагностику ошибок, навигацию, форматирование и hover-информацию.  
Поддерживает линтинг для Dockerfile.  
[docker-language-server github page](https://github.com/docker/docker-language-server)  

`dockerfmt`  
Форматтер для Dockerfile.  
Он автоматически приводит Dockerfile к единому стилю: форматирует директивы, нормализует пробелы и форматирует shell-команды.  
Умеет преобразовывать устаревший синтаксис ENV.  
[dockerfmt github page](https://github.com/reteps/dockerfmt)

### Установка

Добавить в `chadrc.lua`:

```lua
-- mason
...
M.mason = {
  pkgs = {
      ...
    "json-lsp",
    "taplo",
    "yaml-language-server",
    "docker-language-server",
    "dockerfmt",
  }
```

Добавить в `configs/lspconfig.lua`:

```lua
require("nvchad.configs.lspconfig").defaults()

local servers = {
    ...
  jsonls = {},
  yamlls = {
    filetypes = { "yaml", "yaml.docker-compose" },
  },
  taplo = {},
  docker_language_server = {},
}
...
```

Добавить в `configs/conform.lua`:

```lua
local options = {
    ...
    dockerfile = { "dockerfmt" },
}
```

Выполнить:

```vim
:MasonInstallAll
```

## Часть 4: Установка и настройка отладчика

В [Приложении 6](#%D0%BF%D1%80%D0%B8%D0%BB%D0%BE%D0%B6%D0%B5%D0%BD%D0%B8%D0%B5-6-%D0%BA%D0%B0%D0%BA-%D1%80%D0%B0%D0%B1%D0%BE%D1%82%D0%B0%D0%B5%D1%82-%D0%BE%D1%82%D0%BB%D0%B0%D0%B4%D0%BA%D0%B0) 
представлена наглядная схема того, как работает отладка JS / TS кода в Neovim.

Для отладки JavaScript / TypeScript кода в Neovim нужны два компонента:

*   nvim-dap с дополнительными зависимостями
    
*   js-debug-adapter
    

`nvim-dap`  
Это DAP-клиент, устанавливаемый как Neovim-плагин через Lazy. Сам nvim-dap - это не отладчик, а "оператор", 
который управляет сторонними отладчиками (адаптерами) используя протокол DAP и передаёт Neovim данные для 
отображения (breakpoints, стек, переменные, etc). Отображением информации занимаются встроенные механизмы 
Neovim и UI-плагины, устанавливаемые в качестве зависимостей.  

`js-debug-adapter`  
Это официальный и самый продвинутый отладчик (адаптер) от Microsoft. Он устанавливается через Mason и 
управляет реальным отладчиком. Реальный отладчик - это встроенный в Node.js V8 Inspector - отладочный 
движок, который предоставляет CDP (Chrome DevTools Protocol). То есть js-debug-adapter транслирует команды 
от Neovim к реальному отладчику и обратно. Он поддерживает отладку как серверного кода (Node.js), так и 
фронтенда (в связке с браузером), а также отлично работает с TypeScript без предварительной ручной компиляции. 
  
js-debug-adapter поддерживает два сценария отладки:

*   Отладка серверного кода (Node.js / SSR)
    
*   Отладка клиентского кода (который работает в браузере)
    
Для каждого сценария необходимо создать собственную конфигурацию.

### Установка js-debug-adapter

Устанавливается через Mason.
Добавить в `chadrc.lua`:

```lua
M.mason = {
  pkgs = {
    ...,
    "js-debug-adapter"
}
...
```

Выполнить:

```vim
:MasonInstallAll
```

### Установка и конфигурация nvim-dap

Для комфортной отладки потребуется установить nvim-dap и его зависимости:

`nvim-dap-ui`  
Графический интерфейс для nvim-dap: панели со стеком вызовов, переменными, точками останова, консолью (REPL) и т.д.  
  
`nvim-dap-virtual-text`  
Показывает значения переменных прямо рядом с кодом, используя тот же механизм virtual text (extmarks), что и подсказки LSP-сервера. 
  
`nvim-nio`  
Библиотека для асинхронного ввода-вывода, зависимость nvim-dap-ui.  
  
В первую очередь создайте файл конфигурации для nvim-dap, в котором настроите используемые горячие клавиши.
Для этого в `plugins/nvim-dap/nvim-dap-keys.lua` нужно создать следующий конфиг:

```lua
local M = {}

M.keys = {
    -- Установить условный breakpoint (с выражением)
    { "<leader>dB", function() require("dap").set_breakpoint(vim.fn.input('Breakpoint condition: ')) end, desc = "Breakpoint Condition" },
    -- Включить / выключить обычный breakpoint
    { "<leader>db", function() require("dap").toggle_breakpoint() end, desc = "Toggle Breakpoint" },
    -- Запустить или продолжить выполнение программы
    { "<leader>dc", function() require("dap").continue() end, desc = "Run/Continue" },
    -- Запустить с аргументами (пользовательская функция `get_args` должна быть определена где-то в конфиге)
    -- { "<leader>da", function() require("dap").continue({ before = get_args }) end, desc = "Run with Args" },
    -- Запустить до курсора
    { "<leader>dC", function() require("dap").run_to_cursor() end, desc = "Run to Cursor" },
    -- Перейти к строке (без выполнения)
    { "<leader>dg", function() require("dap").goto_() end, desc = "Go to Line (No Execute)" },
    -- Шаг внутрь (step into)
    { "<leader>di", function() require("dap").step_into() end, desc = "Step Into" },
    -- Переместиться вниз по call stack
    { "<leader>dj", function() require("dap").down() end, desc = "Down" },
    -- Переместиться вверх по call stack
    { "<leader>dk", function() require("dap").up() end, desc = "Up" },
    -- Запустить последний запуск
    { "<leader>dl", function() require("dap").run_last() end, desc = "Run Last" },
    -- Шаг наружу (step out)
    { "<leader>do", function() require("dap").step_out() end, desc = "Step Out" },
    -- Шаг через (step over)
    { "<leader>dO", function() require("dap").step_over() end, desc = "Step Over" },
    -- Поставить выполнение на паузу
    { "<leader>dP", function() require("dap").pause() end, desc = "Pause" },
    -- Включить/выключить REPL (интерактивная консоль)
    { "<leader>dr", function() require("dap").repl.toggle() end, desc = "Toggle REPL" },
    -- Показать информацию о текущей отладочной сессии
    { "<leader>ds", function() require("dap").session() end, desc = "Session" },
    -- Завершить отладочную сессию
    { "<leader>dt", function() require("dap").terminate() end, desc = "Terminate" },
    -- Открыть всплывающее окно с информацией (переменные и т.п.)
    { "<leader>dw", function() require("dap.ui.widgets").hover() end, desc = "Widgets" },
}

return M
```

Создайте файл конфигурации nvim-dap-ui `plugins/nvim-dap-ui/nvim-dap-ui-config.lua`:

```lua
local m = {}

function m.setup(opts)
    local dap = require("dap")

    -- подключаем и настраиваем nvim-dap-ui с переданными опциями (opts из lazy plugin config).
    local dapui = require("dapui")
    dapui.setup(opts)

    -- автоматически открываем ui, когда начинается сессия отладки (event_initialized).
    dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open({})
    end
    dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close({})
    end
    -- закрывает ui, когда отладка завершена (event_terminated) или пользователь вышел (event_exited).
    dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close({})
    end

    -- стиль точки останова
    -- определение знака для точки останова
    vim.fn.sign_define('DapBreakpoint', {text='⬤', texthl='DapBreakpoint', linehl='', numhl=''})
    -- определение цветовой группы для точки останова
    vim.cmd('highlight DapBreakpoint guifg=#ff0000 ctermfg=red')
end

return m
```

Горячие клавиши nvim-dap-ui вынесите в отдельный файл `plugins/nvim-dap-ui/nvim-dap-ui-keys.lua`:

```lua
local M = {}

M.keys = {
    -- открыть/закрыть интерфейс отладки (панели переменных, стек вызовов и т.д.)
    { "<leader>du", function() require("dapui").toggle({ }) end, desc = "Dap UI" },
    -- выполнить команду "eval" (вывод значения переменной под курсором)
    { "<leader>de", function() require("dapui").eval() end, desc = "Eval", mode = {"n", "v"} },
}

return M
```

Далее установите nvim-dap со всеми зависимостями и укажите для них созданные выше конфигурации.
Для этого необходимо добавить в `plugins/init.lua`:

```lua
{
    "mfussenegger/nvim-dap",
    ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
    dependencies = {

      -- плагин для и его конфигурации
      {
        "rcarriga/nvim-dap-ui",
        opts = {},
        -- [конфигурация nvim-dap-ui]: горячие клавиши для nvim-dap-ui
        keys = require("plugins.nvim-dap.nvim-dap-ui.nvim-dap-ui-keys").keys,
        dependencies = { "nvim-neotest/nvim-nio" },
        config = function (_, opts)
          -- [конфигурация nvim-dap-ui]:
          require("plugins.nvim-dap.nvim-dap-ui.nvim-dap-ui-config").setup(opts)
        end,
      },
      -- плагин для отображения значения переменных прямо в коде
      {
        "theHamsta/nvim-dap-virtual-text",
        opts = {},
      },
    },

    -- [конфигурация nvim-dap]: hotkeys для управления отладкой
    keys = require("plugins.nvim-dap.nvim-dap-keys").keys,

    -- [конфигурация nvim-dap]
    config = function ()
      -- подсветка строки, где выполнение остановилось
      vim.api.nvim_set_hl(0, "DapStoppedLine", { default = true, link = "Visual" })
      -- setup dap config by VsCode launch.json file
      local vscode = require("dap.ext.vscode")
      local json = require("plenary.json")
      -- DAP читает launch.json с помощью plenary
      vscode.json_decode = function(str)
        return vim.json.decode(json.json_strip_comments(str))
      end

    end,
},
```

### Конфигурация для отладки серверного кода

Конфигурировать nvim-dap вы будете вручную. Главное здесь - указать путь к исполняемому 
файлу js-debug-adapter. Согласно официальной документации js-debug-adapter содержит 
два исполняемых файла:

*   dapDebugServer.js - этот файл используется для работы с Neovim
    
*   vsDebugServer.js - используется только с VSCode.
    

Вынесите конфигурацию в файл `plugins/nvim-dap/nvim-dap-jsdebug.lua` и подключите его к nvim-dap в `plugins/init.lua`.
Создайте файл `nvim-dap-jsdebug.lua` и добавьте туда следующую конфигурацию:

```lua
local dap = require("dap")

-- 1. Регистрируем адаптер с именем "pwa-node" в таблице адаптеров nvim-dap
dap.adapters["pwa-node"] = {
    -- Тип подключения: nvim-dap будет запускать адаптер как сервер и подключаться к нему
    type = "server",
    -- Хост, на котором слушает сервер адаптера
    host = "::1",
    -- Порт: "${port}" означает, что nvim-dap сам выберет свободный порт и подставит его
    port = "${port}",
    -- Описание исполняемого файла, который нужно запустить
    executable = {
        -- Команда для запуска: интерпретатор Node.js (адаптер написан на JS)
        command = "node",
        -- Аргументы: путь к dapDebugServer.js и тот же порт
        args = {
            vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
            "${port}"
        },
    }
}

-- 2. Конфигурации запуска для JS/TS
dap.configurations.javascript = {
    {
        type = "pwa-node",
        request = "launch",
        name = "Launch current file",
        program = "${file}",
        cwd = "${workspaceFolder}",
        console = "integratedTerminal",
    },
}

-- Дублируем те же конфигурации для TypeScript и React
dap.configurations.typescript = dap.configurations.javascript
dap.configurations.javascriptreact = dap.configurations.javascript
dap.configurations.typescriptreact = dap.configurations.javascript
```

Для подключения файла добавьте соответствующую строку в файл `plugins/init.lua`:

```lua
{
    "mfussenegger/nvim-dap",


    -- [Текущий конфиг]
    ...


    -- [конфигурация nvim-dap]
    config = function ()
      -- подсветка строки, где выполнение остановилось
      vim.api.nvim_set_hl(0, "DapStoppedLine", { default = true, link = "Visual" })
      -- setup dap config by VsCode launch.json file
      local vscode = require("dap.ext.vscode")
      local json = require("plenary.json")
      -- DAP читает launch.json с помощью plenary
      vscode.json_decode = function(str)
        return vim.json.decode(json.json_strip_comments(str))
      end

      -- <НОВАЯ СТРОКА> ЗДЕСЬ ПОДКЛЮЧАЕМ ФАЙЛ КОНФИГУРАЦИИ
      -- [конфигурация nvim-dap]: подключаем конфигурацию для JS/TS (js-debug-adapter)
      require("plugins.nvim-dap.nvim-dap-jsdebug")
    end,
},
```

### Конфигурация для отладки клиентского кода

Для отладки клиентского кода используется тот же самый js-debug-adapter, но с указанием 
типа pwa-chrome. Он подключается к Chrome / Edge по CDP и умеет работать с source maps, 
поэтому можно будет ставить breakpoints прямо в `.tsx`, `.jsx` файлах.
  
Для того, чтобы всё это работало, потребуется:

*   Зарегистрировать адаптер pwa-chrome
    
*   Добавить конфигурацию pwa-chrome в `dap.configurations`
    
Итоговый файл `nvim-dap-jsdebug.lua` должен иметь следующую конфигурацию:

```lua
local dap = require("dap")

-- ==========================================
-- АДАПТЕРЫ
-- ==========================================

-- 1. Адаптер для серверного кода (Node.js)
dap.adapters["pwa-node"] = {
    type = "server",
    host = "::1",
    port = "${port}",
    executable = {
        command = "node",
        args = {
            vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
            "${port}"
        },
    }
}

-- 2. Адаптер для клиентского кода (Браузер)
dap.adapters["pwa-chrome"] = {
    type = "server",
    host = "::1",
    port = "${port}",
    executable = {
        command = "node",
        args = {
            vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
            "${port}"
        },
    }
}

-- ==========================================
-- КОНФИГУРАЦИИ ЗАПУСКА
-- ==========================================

-- Конфигурация для серверного кода (Node.js)
dap.configurations.javascript = {
    {
        type = "pwa-node",
        request = "launch",
        name = "Launch current file (Node)",
        program = "${file}",
        cwd = "${workspaceFolder}",
        console = "integratedTerminal",
    },
}

-- Конфигурация для клиентского кода (Браузер)
-- ВАЖНО:
-- request = "launch" означает, что nvim-dap сам откроет браузер.
-- если нужно подключаться к уже открытому браузеру, то request = "attach".
dap.configurations.javascriptreact = {
    {
        type = "pwa-chrome",
        request = "launch",
        name = "Launch Chrome",
        -- адрес вашего Next.js / React приложения
        url = "http://localhost:3000",
        webRoot = "${workspaceFolder}",
        sourceMaps = true,
        console = "integratedTerminal",
        skipFiles = { "<node_internals>/**" },
    },
}

-- Дублируем те же конфигурации для TypeScript и TypeScript React
-- Для Node.js
dap.configurations.typescript = dap.configurations.javascript
-- Для React (JSX и TSX)
dap.configurations.typescriptreact = dap.configurations.javascriptreact
```

### Тонкости отладки

При отладке клиентского кода приложения существует один важный аспект, о котором нужно знать:
по умолчанию вы будете проходить по всем файлам, задействованным в отладке.
И по тем, что вы написали сами, и по всем остальным файлам проекта, которые вовлечены в процесс.
Есть два метода добиться того, чтобы отладчик игнорировал определенные файлы:

1.  smartStep
    
2.  skipFiles
    

smartStep - это параметр в js-debug-adapter, который управляет "умным" пропуском кода, 
неинтересного для разработчика. skipFiles - это параметр в js-debug-adapter, специально предназначенный 
для того, чтобы указывать отладчику пропускать определенные директории и файлы. Для максимальной 
эффективности используйте их вместе.

#### skipFiles

Это параметр в js-debug-adapter, специально предназначенный для того, чтобы указывать отладчику пропускать определенные директории и файлы.
Пример его использования в `nvim-dap-jsdebug.lua`:

```lua
dap.configurations.javascriptreact = {

    {
        type = "pwa-chrome",
        request = "launch",
        name = "Launch Chrome",
        -- адрес вашего Next.js / React приложения
        url = "http://localhost:3000",
        webRoot = "${workspaceFolder}",
        sourceMaps = true,
        console = "integratedTerminal",
        -- пропускать директории и файлы
        skipFiles = {
            "<node_internals>/**",
            "**/node_modules/**"
        },
    },
}
```

Указание директорий не всегда эффективно помогает. Если отладчик всё равно проваливается в некоторые "ненужные" файлы, просто добавьте их в исключения по имени:

```lua
-- пропускать директории и файлы
skipFiles = {
    "<node_internals>/**",
    "**/node_modules/**"
    -- добавим файлы по имени
    "**/runtime-utils.ts",
    "**/dev-base.ts",
}
```

#### smartStep

Чтобы использовать smartStep, достаточно добавить этот параметр в конфигурацию.
Пример его использования в `nvim-dap-jsdebug.lua`:

```lua
dap.configurations.javascriptreact = {
    {
        type = "pwa-chrome",
        request = "launch",
        name = "Launch Chrome",
        -- адрес вашего Next.js / React приложения
        url = "http://localhost:3000",
        webRoot = "${workspaceFolder}",
        sourceMaps = true,
        console = "integratedTerminal",
        -- пропускать директории и файлы
        skipFiles = { "<node_internals>/**", "**/node_modules/**" },
        -- smart step
        smartStep = true,
    },
}
```

### Клиентская отладка

На примере Next.js:

*   Запустить приложение: `npm run dev`
    
*   `:DapContinue` или leader-dc
    

## Часть 5: Husky + lint-staged pre-commit pipeline

Для реализации проверки перед коммитом потребуется два основных инструмента:

*   Husky
    
*   lint-staged
    
`Husky`  
Позволяет автоматически запускать проверки сообщений коммита, кода и тесты при коммите или push.

`lint-staged`  
Применяет команды, настроенные в конфиге (в package.json) к файлам, добавленным в staging area.

### Установка Husky

Выполняется по [официальной документации](https://typicode.github.io/husky/get-started.html). Установить пакет:

```
npm install --save-dev husky
```

Подключение Husky к текущему git-репозиторию:

```
npx husky init
```

После выполнения этой команды в репозитории будет создан файл `.husky/pre-commit` со строкой-заглушкой `npm test`.

### Установка lint-staged

Установить пакет:

```
npm install --save-dev lint-staged
```

Пример настройки lint-staged правил в `package.json`:

```lua
{
  "lint-staged": {
    "*.{js,jsx,ts,tsx}": [
      "eslint",
      "prettier --write"
    ],
    "*.{json,css,scss,md}": [
      "prettier --write"
    ]
  }
}
```

Далее, необходимо заменить `npm test` на `npx lint-staged` в `.husky/pre-commit`.  
  
Готово, можно коммитить.

### Игнорировать проверки

```bash
git commit -m "commit message" -n ## или --no-verify
```

## Часть 6: Пользовательские сниппеты

Разберём на следующем примере - удобный приём: в любой момент развернуть шаблон Tailwind-классов.  
  
Шаблон выглядит так:

```lua
className={cn(
  // layout
  "", // general
  "", // breakpoints

  // size
  "",
  "",

  // spacing
  "",
  "",

  // typography
  "",
  "",

  // borders / effects
  "",
  "",
)}
```

NvChad поставляется с предустановленным плагином LuaSnip - движком сниппетов, который позволяет 
вставлять заготовленные куски кода по короткому триггеру. LuaSnip умеет получать сниппеты из разных 
источников: в NvChad, например, из коробки предустановлена коллекция friendly-snippets, с которой 
движок работает по умолчанию. При этом LuaSnip умеет работать и с кастомными (пользовательскими) 
сниппетами, что в ряде случаев очень удобно. Добавление пользовательских сниппетов делается в два шага:

1.  Настройка LuaSnip
    
2.  Создание сниппетов
    

### Настройка LuaSnip

Создать в `~/.config/nvim/lua/` директорию `snippets` - здесь будут храниться пользовательские сниппеты.
После этого необходимо добавить этот путь в конфигурацию LuaSnip. Для этого в файл `plugins/init.lua` необходимо добавить:

```lua
{
    "L3MON4D3/LuaSnip",
    config = function(_, opts)
      require("luasnip").config.set_config(opts)
      require("nvchad.configs.luasnip")

      require("luasnip.loaders.from_lua").load({
        paths = { vim.fn.stdpath("config") .. "/lua/snippets" }
      })
    end,
},
```

### Создание сниппетов

Чтобы LuaSnip корректно ассоциировал определённые наборы сниппетов с определёнными filetypes (например, не предлагал Python-сниппеты в JavaScript-коде),
согласно спецификации LuaSnip файлы пользовательских сниппетов в директории `~/.config/nvim/lua/snippets/` нужно называть по имени filetype.
В этом примере рассматриваются сниппеты для React-проектов на JavaScript, поэтому файл нужно назвать `javascriptreact.lua`.
В него нужно добавить следующий код:

```lua
local ls = require("luasnip")
local s = ls.snippet
local fmt = require("luasnip.extras.fmt").fmt
local i = ls.insert_node

return {
  s({ trig = "cntw", dscr = "My custom tailwind cn template" },
    fmt([[
      className={{cn(
        // layout
        "",
        "",

        // size
        "",
        "",

        // spacing
        "",
        "",

        // typography
        "",
        "",

        // borders / effects
        "",
        "",
      )}}]],
    { i(1, "general") }, { strict = false }
  )),
}
```

Далее, перезапустите Neovim. Теперь сниппет будет доступен по триггеру `cntw` в меню автодополнения.

## Полезные плагины

### AI-ассистент

`yetone/avante.nvim`  
[avante github page](https://github.com/yetone/avante.nvim)

### Навигация и редактирование

`folke/flash.nvim`  
Быстрые прыжки по тексту.  
Улучшенные motions f/t.  
[flash github page](https://github.com/folke/flash.nvim)  
  
`kevinhwang91/nvim-ufo`  
Улучшает встроенный folding.  
[neovim ufo github page](https://github.com/kevinhwang91/nvim-ufo)  
  
`mg979/vim-visual-multi`  
Полноценное multi-cursor редактирование.  
Одновременная работа с несколькими курсорами и выделениями.  
[vim-visual-multi github page](https://github.com/mg979/vim-visual-multi)  
  
`hinell/duplicate.nvim`  
Удобное дублирование строк и выделенных блоков.  
[duplicate github page](https://github.com/hinell/duplicate.nvim)  
  
`fedepujol/move.nvim`  
Перемещение строк и блоков с возможностью сохранения отступов.  
[move github page](https://github.com/fedepujol/move.nvim)  
  
### Уведомления и интерфейс

`folke/noice.nvim`  

Заменяет стандартный UI для сообщений, командной строки и popup-меню:

*   Отображает уведомления с помощью notify.nvim
    
*   Позволяет гибко маршрутизировать сообщения от Neovim и отображать их в разных представлениях
    
*   Ведёт историю сообщений
    
*   Добавляет UI для Command line
    
*   Добавляет UI для поиска
    
*   Добавляет UI для Hover-документации от LSP
    
*   Добавляет UI для LSP signature help
    
*   Подсвечивает синтаксис Vim / Lua прямо в Command line
    
*   Отображает длинный вывод команд в обычных буферах / split
    
*   Подсвечивает синтаксис Vim / Lua прямо в Command line

[noice github page](https://github.com/folke/noice.nvim)  

`lukas-reineke/indent-blankline.nvim`  
Подсветка направляющих отступов и вложенности.  
Улучшает читаемость кода.  
[indent-blankline github page](https://github.com/lukas-reineke/indent-blankline.nvim)  
  
`HiPhish/rainbow-delimiters.nvim`  
Подсвечивает вложенные разделители, теги и ключевые слова разными цветами.  
Улучшает читаемость кода (особенно html и jsx).  
[rainbow-delimiters github page](https://github.com/hiphish/rainbow-delimiters.nvim)  
  
`folke/todo-comments.nvim`  
Подсвечивает теги комментариев (FIX, TODO, NOTE, PERF, HACK, WARNING).  
Улучшает читаемость кода.  
[todo-comments github page](https://github.com/folke/todo-comments.nvim)  
  
`karb94/neoscroll`  
Добавляет плавную анимацию прокрутки в Neovim вместо резких скачков при перемещении по файлу.  
[neoscroll github page](https://github.com/karb94/neoscroll.nvim)  
  
`sphamba/smear-cursor.nvim`  
Дополнительная анимация для курсора.  
Позволяет лучше замечать перемещения курсора.  
[smear-cursor github page](https://github.com/sphamba/smear-cursor.nvim)  
  
`MeanderingProgrammer/render-markdown.nvim`  
Рендеринг Markdown прямо в буфере Neovim.  
[render-markdown github page](https://github.com/MeanderingProgrammer/render-markdown.nvim)  
  
### Интеграция LSP

`nvimdev/lspsaga.nvim`  
Улучшает встроенный LSP-интерфейс Neovim, предоставляя более удобный UI для навигации, диагностики, code actions и работы с символами:

*   Показывает диагностику LSP в удобных float-окнах и позволяет быстро переходить между ошибками
    
*   Даёт Finder для поиска определений, ссылок и других LSP-символов
    
*   Добавляет Peek Definition / Peek Type Definition - просмотр определения прямо во всплывающем окне
    
*   Улучшает Hover - отображение документации и информации о символе
    
*   Добавляет удобный Rename с предварительным просмотром изменений и поиском / заменой по проекту
    
*   Показывает Code Actions в отдельном UI с live preview
    
*   Показывает Lightbulb при наличии доступных Code Actions
    
*   Добавляет Call Hierarchy - поиск входящих и исходящих вызовов
    
*   Показывает реализации интерфейсов и позволяет быстро переходить к ним
    
*   Добавляет Outline - дерево символов текущего файла
    
*   Добавляет Breadcrumbs - текущий путь по символам в winbar
    
*   Улучшает переходы Go to Definition / Type Definition визуальным beacon-индикатором
    
*   Добавляет float terminal
    
*   Предоставляет единый настраиваемый UI для LSP float-окон, границ, иконок и preview
    
[lspsaga github page](https://github.com/nvimdev/lspsaga.nvim)  
  
`folke/trouble.nvim`  
Предоставляет единый удобный UI для диагностики и результатов LSP, Quickfix 
и Location List. Удобно для копирования сообщений LSP и линтера.  
[trouble github page](https://github.com/folke/trouble.nvim)  

### Интеграция Git

`NeogitOrg/neogit`  
Git-клиент внутри Neovim  
[neogit github page](https://github.com/NeogitOrg/neogit)  

## Список использованных материалов

Neovim: [Neovim official website](https://neovim.io/)  
Neovim: [Neovim github page](https://github.com/neovim/neovim)  
  
NvChad: [NvChad official website](https://nvchad.com/)  
NvChad: [NvChad github page](https://github.com/NvChad/NvChad)  
  
dotfyle - сервис для поиска Neovim-плагинов: [dotfyle](https://dotfyle.com/)  

lazy: [lazy plugin manager docs](https://lazy.folke.io/)  
lazyvim: [lazyvim setup docs](https://www.lazyvim.org/)  

debug adapter docs: [nvim-dap javascript documentation](https://codeberg.org/mfussenegger/nvim-dap/wiki/Debug-Adapter-installation#javascript)  
debugging guide: [guide to debugging in neovim](https://tamerlan.dev/a-guide-to-debugging-applications-in-neovim/)  
lazyvim dap spec: [lazyvim dap core specification](https://www.lazyvim.org/extras/dap/core)  

документация tsconfig.json: [typescript-lang docs](https://www.typescriptlang.org/docs/handbook/tsconfig-json.html)  
  
JazzyGrim fullstack developer dots: [JazzyGrim github repo](https://github.com/JazzyGrim)  
Takuya Matsuyama docs: [craftzdog github repo](https://github.com/craftzdog)  

## Приложение 1: Плагины NvChad по умолчанию

### Плагины NvChad

Базовые плагины фреймворка NvChad, обеспечивающие его работу, темы и пользовательские меню.
| Плагин | Описание | Ссылка |
| --- | --- | --- |
| nvchad/base46 | Движок тем NvChad: управление цветовыми схемами, переопределение highlight-групп, интеграции с плагинами | [https://github.com/NvChad/base46](https://github.com/NvChad/base46) |
| nvchad/ui | UI-слой NvChad: statusline, tabufline (вкладки + буферы), cheatsheet, theme switcher, updater | [https://github.com/NvChad/ui](https://github.com/NvChad/ui) |
| nvzone/menu | Библиотека для создания всплывающих меню (используется minty и другими nvzone-плагинами) | [https://github.com/nvzone/menu](https://github.com/nvzone/menu) |
| nvzone/volt | Фреймворк для создания реактивных UI-компонентов внутри Neovim | [https://github.com/nvzone/volt](https://github.com/nvzone/volt) |
| nvzone/minty | Инструменты подбора и манипуляции цветом: команды Huefy и Shades | [https://github.com/nvzone/minty](https://github.com/nvzone/minty) |

### Плагины для автодополнения

Система автодополнения (completion) и всё, что с ней связано: движок сниппетов, источники, авто-закрытие скобок.
| Плагин | Описание | Ссылка |
| --- | --- | --- |
| saghen/blink.cmp | Основной фреймворк автодополнения (completion engine) | [https://github.com/saghen/blink.cmp](https://github.com/saghen/blink.cmp) |
| L3MON4D3/LuaSnip | Движок сниппетов с поддержкой сложных преобразований | [https://github.com/L3MON4D3/LuaSnip](https://github.com/L3MON4D3/LuaSnip) |
| rafamadriz/friendly-snippets | Коллекция готовых сниппетов для множества языков и фреймворков | [https://github.com/rafamadriz/friendly-snippets](https://github.com/rafamadriz/friendly-snippets) |
| windwp/nvim-autopairs | Автоматическое закрытие скобок, кавычек и других парных символов | [https://github.com/windwp/nvim-autopairs](https://github.com/windwp/nvim-autopairs) |

### Плагины интерфейса

Плагины, отвечающие за визуальное оформление, навигацию и отображение информации.
| Плагин | Описание | Ссылка |
| --- | --- | --- |
| nvim-tree/nvim-web-devicons | Набор иконок для типов файлов (используется nvim-tree, telescope и др.) | [https://github.com/nvim-tree/nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) |
| nvim-tree/nvim-tree.lua | Файловый менеджер в виде дерева директорий | [https://github.com/nvim-tree/nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) |
| folke/which-key.nvim | Всплывающая подсказка по доступным hotkeys при нажатии leader | [https://github.com/folke/which-key.nvim](https://github.com/folke/which-key.nvim) |
| lukas-reineke/indent-blankline.nvim | Вертикальные линии отступов (indent guides) и подсветка scope-блоков | [https://github.com/lukas-reineke/indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) |

### Инструменты

Инструменты для разработки: LSP, форматирование, подсветка синтаксиса.
| Плагин | Описание | Ссылка |
| --- | --- | --- |
| mason-org/mason.nvim | Менеджер внешних инструментов: LSP-серверы, DAP-адаптеры, линтеры, форматтеры | [https://github.com/mason-org/mason.nvim](https://github.com/mason-org/mason.nvim) |
| neovim/nvim-lspconfig | Стандартная конфигурация LSP-серверов для Neovim | [https://github.com/neovim/nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) |
| stevearc/conform.nvim | Форматирование кода с поддержкой множества форматтеров и LSP-fallback | [https://github.com/stevearc/conform.nvim](https://github.com/stevearc/conform.nvim) |
| nvim-treesitter/nvim-treesitter | Синтаксический парсер: улучшенная подсветка, навигация по AST, инкрементальный выбор | [https://github.com/nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) |

### Другое

Плагины общего назначения, не вошедшие в предыдущие категории.
| Плагин | Описание | Ссылка |
| --- | --- | --- |
| nvim-lua/plenary.nvim | Набор Lua-утилит (JSON, Path, async-операции, job control) - зависимость многих плагинов | [https://github.com/nvim-lua/plenary.nvim](https://github.com/nvim-lua/plenary.nvim) |
| nvim-telescope/telescope.nvim | Универсальный fuzzy-поиск: файлы, grep, diagnostics, git, LSP и сотни расширений | [https://github.com/nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) |
| lewis6991/gitsigns.nvim | Git-значки в gutter-колонке: добавлено, изменено, удалено, blame, hunk-навигация | [https://github.com/lewis6991/gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) |

## Приложение 2: Как работает подсветка синтаксиса

В современных версиях Neovim движок tree-sitter встроен в Neovim. Плагин `nvim-treesitter.nvim` - это надстройка, 
которая устанавливает парсеры и поставляет файлы запросов. Саму подсветку выполняет встроенный движок tree-sitter.
Работает примерно так:

1.  Определение filetype (*.py, *.html, etc).
    
2.  Включение подсветки (включается подсветка tree-sitter для буфера).
    
3.  Поиск парсера (Neovim проверяет установлен ли для этого языка парсер).
    
4.  Построение дерева (если парсер найден, движок tree-sitter строит AST - синтаксическое дерево).
    
5.  Применение запросов (подбирается файл запроса: такой файл описывает, каким узлам дерева какая синтаксическая роль соответствует. Движок tree-sitter помечает узлы специальными именами).
    
6.  Раскраска (эти имена и есть группы подсветки highlight groups. Neovim берёт для них цвета, заданные текущей цветовой схемой).
    

## Приложение 3: Как работает LSP

Language Server Protocol (LSP) - это протокол обмена данными между LSP-клиентом и LSP-сервером.
LSP-клиент встроен в сам Neovim. LSP-серверы, специфичные для каждого языка программирования или разметки, устанавливаются отдельно - в нашем случае через Mason.
LSP-сервер может поддерживать автодополнение кода, диагностику, переход к определению (go to definition), подсветку семантических элементов и другие возможности. Функциональность у разных LSP-серверов разная: один сервер может уметь всё перечисленное, другой - только часть.
Встроенному LSP-клиенту для запуска конкретного сервера нужна конфигурация: как его запустить, в какой директории проекта работать, какие настройки ему передать.  
Писать это вручную для каждого сервера неудобно, поэтому используется плагин nvim-lspconfig - он не запускает серверы сам, а просто хранит готовые конфигурации для множества известных LSP-серверов и документацию по ним.  
Neovim использует эти конфигурации, а запускает и поддерживает соединение с сервером уже сам, силами встроенного LSP-клиента.
  
![Как работает LSP](./images/lsp.svg)

## Приложение 4: Как работает LSP-поддержка JavaScript / TypeScript в Neovim

### Как это работает

В процессе участвуют две основные сущности:
`tsserver` - Это движок со своим собственным протоколом из пакета typescript, который изначально создавался для VSCode.
Содержит компилятор и всю языковую логику: разбор кода, проверку типов, автодополнение, поиск определений, рефакторинги.
Mason установит пакет typescript по умолчанию при установке ts_ls (как зависимость ts_ls). 
  
Посмотреть файлы пакета можно здесь: `~/.local/share/nvim/mason/packages/typescript-language-server/node_modules/`.  
  
Поэтому локальная установка typescript в проект (например, при работе с чистым JS) не требуется. `ts_ls` - Это 
LSP-обертка над tsserver. Принимает запросы от LSP-клиента Neovim, переводит их в формат tsserver, получает ответ 
и возвращает его обратно в LSP-клиент. Он сам ничего не анализирует - только проксирует. Один и тот же ts_ls + tsserver 
обслуживает: javascript, javascriptreact, typescript, typescriptreact.

### Основные возможности предоставляемые ts_ls + tsserver

**Навигация и понимание кода:**

*   Переход к определению (textDocument/definition)
    
*   Поиск ссылок (textDocument/references)
    
*   Навигация по символам документа (textDocument/documentSymbol)
    
*   Поиск символов в рабочей области (workspace/symbol)
    
*   Подсветка вхождений (textDocument/documentHighlight)
    
*   Иерархия вызовов (callHierarchy)
    

**Автодополнение и подсказки:**

*   Автодополнение кода (textDocument/completion с resolve)
    
*   Подсказки при наведении (textDocument/hover)
    
*   Помощь по сигнатурам функций (textDocument/signatureHelp)
    
*   Inlay hints - встроенные аннотации типов и имён параметров (textDocument/inlayHint)
    

**Редактирование и рефакторинг:**

*   Переименование символов (textDocument/rename, prepareRename)
    
*   Форматирование документа и диапазона (textDocument/formatting, rangeFormatting)
    
*   Code actions (textDocument/codeAction) - быстрые исправления и рефакторинги
    

**Code Actions для сохранения файла:**

*   `source.fixAll.ts` - исправление unreachable code, await вне async-функций, некорректных интерфейсов
    
*   `source.removeUnused.ts` - удаление неиспользуемых переменных
    
*   `source.addMissingImports.ts` - добавление импортов для используемых, но не импортированных символов
    
*   `source.removeUnusedImports.ts` - удаление неиспользуемых импортов
    
*   `source.sortImports.ts` - сортировка импортов
    
*   `source.organizeImports.ts` - организация и удаление неиспользуемых импортов
    

**Специальные возможности:**

*   Code Lenses для отображения количества ссылок и реализаций символов
    
*   Уведомление о версии TypeScript ($/typescriptVersion)
    

**Workspace-команды:** _typescript.goToSourceDefinition, _typescript.applyRefactoring, _typescript.organizeImports и другие  
  
**Поддержка плагинов** (например, @vue/typescript-plugin для Vue)  
  
**Важно:** ts_ls не поддерживает inlayHint/resolve и workspace/inlayHint/refresh  
  
Практически все эти возможности активируются автоматически при подключении ts_ls к Neovim - дополнительная настройка 
требуется только для специфических вещей вроде code actions on save или inlay hints (через settings в конфигурации).

## Приложение 5: Как работает автодополнение
 
![Как работает автодополнение](./images/autocmp.svg)

*В NvChad начиная с версии 2.5 предустановлен плагин blink.cmp вместо старого nvim-cmp*

У встроенного LSP-клиента есть базовая поддержка автодополнения, но этого не хватит для полноценной работы с кодом, поэтому для полноценной работы с автодополнением в NvChad предустановлен плагин `blink.cmp`. 
Это современный движок, который пришел на смену nvim-cmp, который использовался в NvChad ранее (до версии 2.5). Плагин `blink.cmp` совмещает в себе одном все возможности, для которых раньше требовалась связка nvim-cmp + sources + fuzzy search. 
Базовые источники изначально встроены в `blink.cmp` и обычно их достаточно для полноценной работы. Но при необходимости `blink.cmp` можно расширять пользовательскими источниками и сторонними расширениями. Автодополнение активно в режиме вставки и в командной строке.

## Приложение 6: Как работает отладка

Как устроена отладка с помощью nvim-dap и js-debug-adapter, подробно описано выше, в Части 4. 
Ниже - только наглядная схема.
  
![Как работает отладка](./images/jsdebug.svg)

## Советы и хитрости

### Подсветка строки с курсором

Раскомментировать в `options.lua`:

```lua
require "nvchad.options"

local o = vim.o

-- enable cursorline
o.cursorlineopt ='both'
```

Цвет подсветки устанавливается в `chadrc.lua`:

```lua
hl_override = {
    ...
    CursorLine = { bg = "#343b49" },
}
```

### Корректное определение типов файлов на примере docker-compose

Как распознаётся тип текущего файла:

```vim
:set filetype?
```

Создать файл filetypes.lua в `~/.config/nvim/lua/`:

```lua
vim.filetype.add({
  filename = {
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["compose.yaml"] = "yaml.docker-compose",
  },
})
```

Добавить в `init.lua`:

```lua
...
require "filetypes"
...
```

Перепроверить `filetype?`

### Решение проблемы с надоедливыми HTML-тегами emmet в автодополнении

Установленный во второй части `emmet-language-server`, который активируется в typescriptreact и javascriptreact буферах является источником автодополнения для `blink.cmp`.
При этом сам `emmet_language_server` не умеет определять контекст JSX и поэтому может предлагать свои теги в любом месте файла и это поведение может быть довольно надоедливым.
Решение этой проблемы существует и оно описано на [github странице emmet_language_server](https://github.com/olrtg/emmet-language-server/issues/42).  

В решении предлагается настроить фильтрацию предложений `emmet_language_server` на уровне blink.cmp. Для того, чтобы использовать фильтрацию необходимо добавить в файл
`plugins/init.lua` следующую конфигурацию:  

```lua
{
    "saghen/blink.cmp",
    opts = {
      sources = {
        providers = {
          lsp = {
            name = "LSP",
            module = "blink.cmp.sources.lsp",
            transform_items = function(ctx, items)
              if not vim.tbl_contains({ "typescriptreact", "javascriptreact" }, vim.bo[ctx.bufnr].filetype) then
                return items
              end

              return vim.tbl_filter(function(item)
                if item.client_name ~= "emmet_language_server" then
                  return true
                end

                local node = vim.treesitter.get_node()
                while node do
                  local t = node:type()
                  if
                    t == "jsx_element"
                    or t == "jsx_self_closing_element"
                    or t == "jsx_opening_element"
                    or t == "jsx_fragment"
                    or t == "jsx_expression"
                  then
                    return true
                  end
                  node = node:parent()
                end
                return false
              end, items)
            end,
          },
        },
      },
    },
},

```

Теперь `blink.cmp` будет использовать tree-sitter для определения контекста и если курсор находится вне контекста JSX, то предложения `emmet_language_server` пропадут из 
выдачи `blink.cmp`.
