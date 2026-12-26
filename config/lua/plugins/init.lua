return {

  -- ─────────────────────────────────────────────────────────────────────────────
  --  romz987  ·  Конфигурация встроенных плагинов
  -- -----------------------------------------------------------------------------
  --  Префикс [romz987] в этом блоке означает, что я вносил
  --  изменения в конфигурацию плагина
  -- ─────────────────────────────────────────────────────────────────────────────

  -- conform.nvim: форматирование кода в neovim
  {
    "stevearc/conform.nvim",
    event = { "BufReadPre", "BufNewFile" },
    -- event = 'BufWritePre', -- uncomment for format on save
    opts = require "configs.conform",
  },

  -- nvim-lspconfig: набор конфигураций для lsp
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- [romz987] blink.cmp автодополнение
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

  -- [romz987] luasnip: движок для сниппетов
  {
    "L3MON4D3/LuaSnip",
    config = function(_, opts)
      require("luasnip").config.set_config(opts)
      require "nvchad.configs.luasnip"
      -- подхватить директорию для кастомных сниппетов
      require("luasnip.loaders.from_lua").load {
        paths = { vim.fn.stdpath "config" .. "/lua/snippets" },
      }
    end,
  },

  -- [romz987] nvim-tree: файловый менеджер для neovim
  {
    "nvim-tree/nvim-tree.lua",
    opts = function(_, opts)
      local user_opts = require "configs.nvimtree"
      return vim.tbl_deep_extend("force", opts, user_opts)
    end,
  },

  -- [romz987] nvim-treesitter: подсветка синтаксиса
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
      -- Показать список всех доступных парсеров через Noice
      vim.api.nvim_create_user_command("TSAvailable", function()
        local ts = require "nvim-treesitter"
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
    end,
  },

  -- ─────────────────────────────────────────────────────────────────────────────
  --  Пользовательские плагины
  -- ─────────────────────────────────────────────────────────────────────────────

  -- ─────────────────────────────────────────────────────────────────────────────
  --  romz987  ·  Интеграция AI-инструментов
  -- ─────────────────────────────────────────────────────────────────────────────

  -- Avante AI Client
  {
    "yetone/avante.nvim",
    enabled = false,
    event = "VeryLazy",
    build = vim.fn.has "win32" ~= 0 and "powershell -ExecutionPolicy Bypass -File Build.ps1 -BuildFromSource false"
      or "make",
    version = "*",
    opts = {
      provider = "openai_dpkf",
      providers = {
        -- Пример подключения deepseek-v4-flash от vsellm.ru
        openai_dpkf = {
          __inherited_from = "openai",
          endpoint = "https://api.vsellm.ru/v1",
          model = "deepseek/deepseek-v4-flash",
          api_key_name = "VSELLM_API_KEY",
          max_tokens = 4096,
          -- запретить deepthinking (там, где он есть)
          extra_body = {
            thinking = {
              type = "disabled",
            },
          },
        },
      },
    },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
      "stevearc/dressing.nvim",
    },
  },

  -- ─────────────────────────────────────────────────────────────────────────────
  --  romz987  ·  Продвинутые навигация и редактирование
  -- ─────────────────────────────────────────────────────────────────────────────

  -- flash.nvim: продвинутая навигация
  {
    "folke/flash.nvim",
    enabled = true,
    event = "VeryLazy",
    opts = {},
    keys = {
      {
        "s",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "Flash",
      },
      {
        "S",
        mode = { "n", "x", "o" },
        function()
          require("flash").treesitter()
        end,
        desc = "Flash Treesitter",
      },
      {
        "r",
        mode = "o",
        function()
          require("flash").remote()
        end,
        desc = "Remote Flash",
      },
      {
        "R",
        mode = { "o", "x" },
        function()
          require("flash").treesitter_search()
        end,
        desc = "Treesitter Search",
      },
      {
        "<c-s>",
        mode = { "c" },
        function()
          require("flash").toggle()
        end,
        desc = "Toggle Flash Search",
      },
    },
  },

  -- neoscroll.nvim: анимация прокрутки
  {
    "karb94/neoscroll.nvim",
    enabled = true,
    event = "VeryLazy",
    opts = {},
  },

  -- nvim-ufo: продвинутый фолдинг
  {
    "kevinhwang91/nvim-ufo",
    enabled = true,
    event = "BufReadPost",
    dependencies = {
      "kevinhwang91/promise-async",
    },
    init = function()
      vim.o.foldcolumn = "1"
      vim.o.foldlevel = 99
      vim.o.foldlevelstart = 99
      vim.o.foldenable = true
    end,
    opts = {
      provider_selector = function()
        return { "treesitter", "indent" }
      end,
    },
    keys = {
      {
        "zR",
        function()
          require("ufo").openAllFolds()
        end,
        desc = "Open all folds",
      },
      {
        "zM",
        function()
          require("ufo").closeAllFolds()
        end,
        desc = "Close all folds",
      },
    },
  },

  -- vim-visual-multi: мультикурсор редактирование
  {
    "mg979/vim-visual-multi",
    enabled = true,
    branch = "master",
    init = function()
      vim.g.VM_maps = {
        ["Find Under"] = "<M-n>",
        ["Find Subword Under"] = "<M-n>",
      }
    end,
  },

  -- duplicate.nvim: продвинутое копирование строк и целых блоков
  {
    "hinell/duplicate.nvim",
    enabled = false,
    event = "BufReadPost",
    config = function()
      require("duplicate").setup()
    end,
  },

  -- move.nvim: перемещение строк и целых блоков
  {
    "fedepujol/move.nvim",
    enabled = true,
    opts = {
      line = {
        enable = true,
        indent = true,
      },
      block = {
        enable = true,
        -- сохраняет/корректирует отступы при перемещении блока
        indent = true,
      },
      word = {
        enable = true,
      },
      char = {
        enable = false,
      },
    },
    keys = {
      -- Normal Mode
      { "<A-j>", ":MoveLine(1)<CR>", desc = "Move Line Up" },
      { "<A-k>", ":MoveLine(-1)<CR>", desc = "Move Line Down" },
      { "<A-h>", ":MoveHChar(-1)<CR>", desc = "Move Character Left" },
      { "<A-l>", ":MoveHChar(1)<CR>", desc = "Move Character Right" },
      { "<leader>wf", ":MoveWord(-1)<CR>", mode = "n", desc = "Move Word Left" },
      { "<leader>wb", ":MoveWord(1)<CR>", mode = "n", desc = "Move Word Right" },
      -- Visual Mode
      { "<A-j>", ":MoveBlock(1)<CR>", mode = "v", desc = "Move Block Up" },
      { "<A-k>", ":MoveBlock(-1)<CR>", mode = "v", desc = "Move Block Down" },
      { "<A-h>", ":MoveHBlock(-1)<CR>", mode = "v", desc = "Move Block Left" },
      { "<A-l>", ":MoveHBlock(1)<CR>", mode = "v", desc = "Move Block Right" },
    },
  },

  -- ─────────────────────────────────────────────────────────────────────────────
  --  romz987  ·  Пользовательский интерфейс
  -- ─────────────────────────────────────────────────────────────────────────────

  -- indent-blankline.nvim: подсветка отступов и scopes
  {
    "lukas-reineke/indent-blankline.nvim",
    enabled = true,
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      -- indent - структура отступов всего файла
      -- scope - уровень вложенности текушей строки
      indent = {
        char = "│",
        highlight = "MsgSeparator",
        smart_indent_cap = true,
      },
      scope = {
        enabled = true,
        char = "┆",
        show_start = true,
        show_end = false,
        injected_languages = true,
        highlight = {
          "PreCondit",
          "Label",
        },
        priority = 500,
      },
      exclude = {
        -- Не нужны indent guides в служебных буферах NvChad
        filetypes = {
          "help",
          "lazy",
          "mason",
          "alpha",
          "dashboard",
          "NvimTree",
          "neo-tree",
          "Trouble",
          "notify",
          "toggleterm",
        },
        -- Не показывать в терминалах и прочих специальных buffer
        buftypes = {
          "terminal",
          "nofile",
          "quickfix",
          "prompt",
        },
      },
    },
  },

  -- nvim-emmet: функционал emmet в neovim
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
      vim.keymap.set({ "n", "v" }, "<leader>me", require("nvim-emmet").wrap_with_abbreviation)
    end,
  },

  -- nvim-ts-autotag: автозакрытие тегов для html / xml / jsx / tsx
  {
    "windwp/nvim-ts-autotag",
    enabled = true,
    dependencies = "nvim-treesitter/nvim-treesitter",
    ft = {
      "html",
      "javascript",
      "javascriptreact",
      "typescript",
      "typescriptreact",
    },
    config = function()
      require("nvim-ts-autotag").setup {
        opts = {
          enable_close = true,
          enable_rename = true,
          enable_close_on_slash = false,
        },
      }
    end,
  },

  -- rainbow-delimiters.nvim: продвинутая подсветка синтаксиса (разделители, теги и ключевые слова)
  {
    "HiPhish/rainbow-delimiters.nvim",
    enabled = true,
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      vim.g.rainbow_delimiters = {
        -- цвета определены в chadrc.lua hl_add
        highlight = {
          "RainbowDelimiterRed",
          "RainbowDelimiterYellow",
          "RainbowDelimiterBlue",
          "RainbowDelimiterOrange",
          "RainbowDelimiterGreen",
          "RainbowDelimiterViolet",
          "RainbowDelimiterCyan",
        },
      }
    end,
  },

  -- render-markdown.nvim: симпатичное отображение markdown прямо в neovim
  {
    "MeanderingProgrammer/render-markdown.nvim",
    enabled = true,
    ft = "markdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {},
  },

  -- todo-comments.nvim: подсветка и навигация по комментариям-тегам (TODO, FIXME, HACK, NOTE, WARN, PERF, TEST)
  {
    "folke/todo-comments.nvim",
    enabled = true,
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      -- your configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
    },
  },

  -- noice.nvim: менеджер уведомлений
  {
    "folke/noice.nvim",
    enabled = true,
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },

    opts = {
      messages = {
        enabled = true,
        view = "notify",
        view_error = "notify",
        view_warn = "notify",
        view_history = "messages",
        view_search = "virtualtext",
      },

      lsp = {
        progress = {
          enabled = true,
          format = "lsp_progress",
          format_done = "lsp_progress_done",
          throttle = 1000 / 30,
          view = "mini",
        },

        override = {
          ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
          ["vim.lsp.util.stylize_markdown"] = true,
        },
      },

      format = {
        notify = {
          { "{message}", hl_group = "NoiceNotifyMessage" },
        },
      },

      views = {
        mini = {
          position = {
            row = -3,
            col = "100%",
          },
        },
      },

      presets = {
        long_message_to_split = true,
        lsp_doc_border = true,
        bottom_search = false,
      },
    },
  },

  -- smear-cursor.nvim: анимация курсора ("смaзанный курсор")
  {
    "sphamba/smear-cursor.nvim",
    enabled = false,
    event = "VeryLazy",
    opts = {
      -- Размытие курсора при переключении буферов или окон.
      smear_between_buffers = true,

      -- Размытие курсора при перемещении внутри строки или на соседние строки.
      -- Для более тонкой настройки используйте `min_horizontal_distance_smear` и `min_vertical_distance_smear`
      smear_between_neighbor_lines = true,

      -- Рисовать размытие в пространстве буфера, а не экрана, при прокрутке.
      scroll_buffer_space = true,

      -- Установите `true`, если ваш шрифт поддерживает символы legacy computing (блочные юникод-символы).
      -- Размытие и частицы будут выглядеть значительно менее блочными.
      legacy_computing_symbols_support = false,

      -- Размытие курсора в режиме вставки.
      -- См. также `vertical_bar_cursor_insert_mode` и `distance_stop_animating_vertical_bar`.
      smear_insert_mode = true,
    },
    setup = {
      stiffness = 0.8,
      trailing_stiffness = 0.5,
      distance_stop_animating = 0.5,
    },
  },

  -- ─────────────────────────────────────────────────────────────────────────────
  --  romz987  ·  Интеграция LSP
  -- ─────────────────────────────────────────────────────────────────────────────

  -- lspsaga.nvim: расширенный UI для LSP (окно диагностики, действия с кодом, переименование, peek-определение)
  {
    "nvimdev/lspsaga.nvim",
    enabled = true,
    event = { "BufReadPost", "BufNewFile" },
    config = function()
      require("lspsaga").setup {}
    end,
    dependencies = {
      "nvim-treesitter/nvim-treesitter", -- optional
      "nvim-tree/nvim-web-devicons", -- optional
    },
  },

  -- trouble.nvim: единый список проблем/символов/LSP-результатов с быстрым переходом и возможностью копирования
  {
    "folke/trouble.nvim",
    enabled = true,
    opts = {},
    cmd = "Trouble",
    keys = {
      {
        "<leader>xx",
        "<cmd>Trouble diagnostics toggle<cr>",
        desc = "Diagnostics (Trouble)",
      },
      {
        "<leader>xX",
        "<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
        desc = "Buffer Diagnostics (Trouble)",
      },
      {
        "<leader>cs",
        "<cmd>Trouble symbols toggle focus=false<cr>",
        desc = "Symbols (Trouble)",
      },
      {
        "<leader>cl",
        "<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
        desc = "LSP Definitions / references / ... (Trouble)",
      },
      {
        "<leader>xL",
        "<cmd>Trouble loclist toggle<cr>",
        desc = "Location List (Trouble)",
      },
      {
        "<leader>xQ",
        "<cmd>Trouble qflist toggle<cr>",
        desc = "Quickfix List (Trouble)",
      },
    },
  },

  -- ─────────────────────────────────────────────────────────────────────────────
  --  romz987  ·  Отладка
  -- ─────────────────────────────────────────────────────────────────────────────

  -- Debug Adapter (DAP)
  {
    "mfussenegger/nvim-dap",
    ft = { "javascript", "typescript", "javascriptreact", "typescriptreact" },
    -- Подключаем горячие клавиши для nvim-dap
    keys = require("plugins.nvim-dap.nvim-dap-keys").keys,
    -- Базовая настройка
    config = function()
      -- подсветка строки, где выполнение остановилось
      vim.api.nvim_set_hl(0, "DapStoppedLine", { default = true, link = "Visual" })
      -- читаем launch.json из .vscode, чтобы не дублировать конфиги отладки вручную
      local vscode = require "dap.ext.vscode"
      local json = require "plenary.json"
      -- в launch.json допустимы комментарии (JSONC), поэтому чистим их перед decode
      vscode.json_decode = function(str)
        return vim.json.decode(json.json_strip_comments(str))
      end
      -- подключаем конфигурацию для JS/TS (js-debug-adapter)
      require "plugins.nvim-dap.nvim-dap-jsdebug"
    end,
    -- Добавляем и настроиваем зависимости
    dependencies = {
      -- nvim-dap-ui: панели отладчика (стек, переменные, breakpoints, REPL)
      {
        "rcarriga/nvim-dap-ui",
        opts = {},
        -- [nvim-dap-ui конфигурация]: setup вынесен в отдельный модуль, чтобы не раздувать конфиг
        config = function(_, opts)
          require("plugins.nvim-dap.nvim-dap-ui.nvim-dap-ui-config").setup(opts)
        end,
        -- [nvim-dap-ui конфигурация]: подключаем горячие клавиши
        keys = require("plugins.nvim-dap.nvim-dap-ui.nvim-dap-ui-keys").keys,
        dependencies = { "nvim-neotest/nvim-nio" },
      },
      -- nvim-dap-virtual-text: значения переменных прямо в коде на время отладки
      {
        "theHamsta/nvim-dap-virtual-text",
        opts = {},
      },
    },
  }
  -- ─────────────────────────────────────────────────────────────────────────────
  --  romz987  ·  Дополнительные инструменты
  -- ─────────────────────────────────────────────────────────────────────────────

  -- nvim-lint: плагин для подключения внешних линтеров к neovim
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local lint = require "lint"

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
  },

  -- neogit: git-интерфейс для neovim
  {
    "NeogitOrg/neogit",
    lazy = true,
    dependencies = {
      "nvim-lua/plenary.nvim", -- required
      "sindrets/diffview.nvim", -- optional

      -- Only one of these is needed.
      "nvim-telescope/telescope.nvim", -- optional
      "ibhagwan/fzf-lua", -- optional
      "nvim-mini/mini.pick", -- optional
      "folke/snacks.nvim", -- optional
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
    },
  },
}
