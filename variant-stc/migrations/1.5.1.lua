-- Migration 1.5.1 : l'interruption de déchargement des trains CITERNE visait une
-- gare « [virtual-signal=signal-item-parameter]… » (contenu solide) au lieu de
-- « [virtual-signal=signal-fluid-parameter]… » : le jeu ne résout jamais le
-- paramètre item sur un wagon de fluide, le train ne partait donc pas décharger.
--
-- Les interruptions 2.0 sont COMMUNES : partagées par nom entre tous les trains
-- qui les portent. Corriger l'interruption via un seul train la corrige pour
-- tous ; on parcourt quand même tous les trains car chaque forme (N wagons,
-- storage) a sa propre interruption « unload fluid … ». Idempotent : une
-- interruption déjà corrigée ne correspond plus au motif.
local BAD  = "[virtual-signal=signal-item-parameter]"
local GOOD = "[virtual-signal=signal-fluid-parameter]"
local UNLOAD_STATION_END = "[virtual-signal=stc2-unload]"

local function is_fluid_unload(name)
  return name and name:find("[color=red]unload fluid", 1, true) ~= nil
end

local fixed = {}
for _, train in pairs(game.train_manager.get_trains({})) do
  local ok, ls = pcall(train.get_schedule)
  if ok and ls then
    for i = 1, ls.interrupt_count do
      local it = ls.get_interrupt(i)
      if it and is_fluid_unload(it.name) and not fixed[it.name] then
        local changed = false
        for _, t in ipairs(it.targets or {}) do
          local st = t.station
          if st and st:sub(1, #BAD) == BAD
              and st:sub(-#UNLOAD_STATION_END) == UNLOAD_STATION_END then
            t.station = GOOD .. st:sub(#BAD + 1)
            changed = true
          end
        end
        if changed then
          pcall(ls.change_interrupt, i, it)
        end
        fixed[it.name] = true
      end
    end
  end
end
