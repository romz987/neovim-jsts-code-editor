local ls = require "luasnip"
local s = ls.snippet
local fmt = require("luasnip.extras.fmt").fmt

return {
  s(
    { trig = "twc", dscr = "Tailwind @apply template" },
    fmt(
      [[
      .twc-template-element {{
        @apply
          /* Base */

          /* Mobile */

          /* Tablet (md) */

          /* Desktop small (lg) */

          /* Desktop (xl) */

          /* Desktop (2xl) */
      }}
    ]],
      {},
      { strict = false }
    )
  ),
}
