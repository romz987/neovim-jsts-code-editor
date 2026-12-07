-- ─────────────────────────────────────────────────────────────────────────────
--  romz987  ·  Конфигурация плагина nvim-dap-ui
-- ─────────────────────────────────────────────────────────────────────────────

local M = {}

function M.setup(opts)
  local dap = require "dap"

  -- Подключаем и настраиваем nvim-dap-ui с переданными опциями (opts из Lazy plugin config).
  local dapui = require "dapui"
  dapui.setup(opts)
  -- Автоматически открываем UI, когда начинается сессия отладки (event_initialized).
  dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open {}
  end
  dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close {}
  end
  -- Закрывает UI, когда отладка завершена (event_terminated) или пользователь вышел (event_exited).
  dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close {}
  end

  -- Стиль точки останова
  -- Определение знака для точки останова
  vim.fn.sign_define("DapBreakpoint", { text = "⬤", texthl = "DapBreakpoint", linehl = "", numhl = "" })
  -- Определение цветовой группы для точки останова
  vim.cmd "highlight DapBreakpoint guifg=#FF0000 ctermfg=red"
end

return M
