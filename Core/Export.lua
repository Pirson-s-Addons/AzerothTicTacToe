local _, ns = ...

-- ==========================================
-- EXPORTAR EL HISTORIAL A LA WEB
-- ==========================================
-- Sin API del juego (se prueba fuera, Tests/export.lua). La web (wow.pirson.dev, Azeroth
-- Tic-Tac-Toe) lo importa y suma las partidas sin duplicar. Formato:
--   ATT1:<personaje>:<AAAAMMDDhhmm>,<W|L|D>,<cobre>,<rival>;<siguiente partida>
-- Los nombres no llevan , ; ni : en el juego; por si acaso se quitan.

local function Clean(s)
    return (tostring(s or "?"):gsub("[,;:]", ""))
end

function ns.ExportHistory(name, history)
    local out = {}
    for _, e in ipairs(history) do
        local y, mo, d, h, mi = tostring(e.date or ""):match("^(%d%d%d%d)%-(%d%d)%-(%d%d) (%d%d):(%d%d)$")
        if y and (e.result == "W" or e.result == "L" or e.result == "D") then
            out[#out + 1] = y .. mo .. d .. h .. mi .. "," .. e.result .. "," .. math.floor(tonumber(e.gold) or 0) .. "," .. Clean(e.rival)
        end
    end
    return "ATT1:" .. Clean(name) .. ":" .. table.concat(out, ";")
end
