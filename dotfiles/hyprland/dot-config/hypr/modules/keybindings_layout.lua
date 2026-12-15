local lib = require("modules.functions")

hl.bind(lib.Super("Tab"), lib.switch_layout, { description = "Switch layout" })

--Swap scrolling culumns
-- hl.bind(lib.Super("bracketleft"), hl.dsp.layout("swapcol l"), { description = "swap collumn left" })
-- hl.bind(lib.Super("bracketright"), hl.dsp.layout("swapcol r"), { description = "swap collumn right" })
hl.bind(lib.Super("r"), hl.dsp.layout("colresize +conf"), { description = "resize collumn smaller" })
hl.bind(lib.SuperShift("r"), hl.dsp.layout("colresize -conf"), { description = "resize collumn larger" })
hl.bind(
  lib.Super("bracketleft"),
  hl.dsp.layout("consume_or_expel prev"),
  { description = "expel if not alone, consume if alone in a column prev" }
)
hl.bind(
  lib.Super("bracketright"),
  hl.dsp.layout("consume_or_expel next"),
  { description = "expel if not alone, consume if alone in a column next" }
)

local function layout_bind(bind_table)
  return function()
    local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()

    if not workspace then
      return
    end

    local layout = workspace.tiled_layout

    if bind_table[layout] then
      hl.dispatch(bind_table[layout])
    end
  end
end

hl.bind(
  "SUPER + A",
  layout_bind({
    scrolling = hl.dsp.layout("swapcol l"), -- Scrolling: swap column with left one
    dwindle = hl.dsp.layout("swapsplit"), -- Dwindle: swap window split
    monocle = hl.dsp.layout("cycleprev"), -- Monocle and master: cycle prev window
    master = hl.dsp.layout("cycleprev"),
  })
)

hl.bind(
  "SUPER + D",
  layout_bind({
    scrolling = hl.dsp.layout("swapcol r"), -- Scrolling: swap column with right one
    dwindle = hl.dsp.layout("togglesplit"), -- Dwindle: toggle window split
    monocle = hl.dsp.layout("cyclenext"), -- Monocle and master: cycle next window
    master = hl.dsp.layout("cyclenext"),
  })
)
hl.bind(lib.Super("RIGHT"), hl.dsp.layout("move +col"))
hl.bind(lib.Super("LEFT"), hl.dsp.layout("move -col"))

hl.bind(lib.Super("C"), hl.dsp.layout("center"))
hl.bind(lib.Super("MINUS"), hl.dsp.layout("colresize -0.1"))
hl.bind(lib.Super("EQUAL"), hl.dsp.layout("colresize +0.1"))
-- Vertical window resizing (height)
hl.bind(lib.SuperCtrl("EQUAL"), hl.dsp.window.resize({ x = 0, y = 50, relative = true }))
hl.bind(lib.SuperCtrl("MINUS"), hl.dsp.window.resize({ x = 0, y = -50, relative = true }))
hl.bind(lib.Super("F"), hl.dsp.layout("fit expand"))
