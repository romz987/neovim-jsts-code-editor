-- ─────────────────────────────────────────────────────────────────────────────
--  romz987  ·  Конфигурация плагина nvim-dap-ui
-- ─────────────────────────────────────────────────────────────────────────────

local M = {}

function M.setup(opts)
    local dap = require("dap")
    local dapui = require("dapui")

    -- инициализация интерфейса отладчика.
    -- opts передаются из spec плагина nvim-dap-ui в Lazy (поле "opts")
    dapui.setup(opts)

    -- автоматически открывать UI при старте сессии отладки
    dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open({})
    end

    -- закрывать UI, когда сессия завершена (event_terminated)
    -- или прервана пользователем (event_exited)
    dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close({})
    end
    dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close({})
    end

    -- стиль точки останова: символ и цвет в gutter-колонке
    vim.fn.sign_define('DapBreakpoint', { text = '⬤', texthl = 'DapBreakpoint', linehl = '', numhl = '' })
    vim.cmd('highlight DapBreakpoint guifg=#FF0000 ctermfg=red')
end

return M
