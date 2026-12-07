local ls = require "luasnip"
local s = ls.snippet
local fmt = require("luasnip.extras.fmt").fmt
local i = ls.insert_node

return {
  s(
    { trig = "cntw", dscr = "Tailwind cn template" },
    fmt(
      [[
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
      { i(1, "general") },
      { strict = false }
    )
  ),
}
