-- ─────────────────────────────────────────────────────────────────────────────
--  romz987  ·  Конфигурация отладчика js-debug-adapter для nvim-dap
-- ─────────────────────────────────────────────────────────────────────────────

local dap = require "dap"

-- ─────────────────────────────────────────────────────────────────────────────
--  romz987  ·  Адаптеры
-- ─────────────────────────────────────────────────────────────────────────────

-- 1. Адаптер для серверного кода (Node.js)
dap.adapters["pwa-node"] = {
  type = "server",
  host = "::1",
  port = "${port}",
  executable = {
    command = "node",
    args = {
      vim.fn.stdpath "data" .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
      "${port}",
    },
  },
}

-- 2. Адаптер для клиентского кода (Браузер)
dap.adapters["pwa-chrome"] = {
  type = "server",
  host = "::1",
  port = "${port}",
  executable = {
    command = "node",
    args = {
      vim.fn.stdpath "data" .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
      "${port}",
    },
  },
}

-- ─────────────────────────────────────────────────────────────────────────────
--  romz987  ·  Конфигурации запуска
-- ─────────────────────────────────────────────────────────────────────────────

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
    -- пропускать директории и файлы (для nextjs проектов)
    skipFiles = {
      "<node_internals>/**",
      "**/node_modules/**",
      "**/.next/**",
      "**/dist/**",
      -- пропускать код, сгенерированный webpack
      "**/webpack-internal://**",
      -- пропускать внутренние fake scripts React Server Component
      "**/rsс://**",
      -- files
      "**/runtime-utils.ts",
      "**/dev-base.ts",
      "**/use-delayed-render.ts",
      "**/dev-overlay.browser.ts",
    },
    smartStep = true,
  },
}

-- Дублируем те же конфигурации для TypeScript и TypeScript React
-- Для Node.js
dap.configurations.typescript = dap.configurations.javascript
-- Для React (JSX и TSX)
dap.configurations.typescriptreact = dap.configurations.javascriptreact
