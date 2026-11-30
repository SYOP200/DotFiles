local c = require("espresso.palette")

local function mode(color)
  return {
    a = { fg = c.bg, bg = color, gui = "bold" },
    b = { fg = c.fg, bg = c.bg_hl },
    c = { fg = c.gray, bg = "NONE" },
  }
end

return {
  normal = mode(c.blue),
  insert = mode(c.green),
  visual = mode(c.purple),
  replace = mode(c.red),
  command = mode(c.yellow),
  terminal = mode(c.cyan),
  inactive = {
    a = { fg = c.gray, bg = "NONE" },
    b = { fg = c.gray, bg = "NONE" },
    c = { fg = c.gray, bg = "NONE" },
  },
}
