-- Comprobacion de Core/Export.lua fuera del juego (ver Tests/run.py)
local ns = {}
assert(loadfile("Core/Export.lua"))("AzerothTicTacToe", ns)

local s = ns.ExportHistory("Caudillo Jr", {
    { date = "2026-12-03 13:45", rival = "Azeroth AI", result = "W", gold = 0 },
    { date = "2026-12-03 13:50", rival = "Pepe Gómez", result = "L", gold = 150000 },
    { date = "2026-12-03 13:55", rival = "Raro:;,", result = "D", gold = 0 },
    { date = "roto", rival = "x", result = "W", gold = 0 }, -- fecha rota: fuera
    { date = "2026-12-03 14:00", rival = "x", result = "X", gold = 0 }, -- caducada: fuera
})
assert(s == "ATT1:Caudillo Jr:202612031345,W,0,Azeroth AI;202612031350,L,150000,Pepe Gómez;202612031355,D,0,Raro", s)
assert(ns.ExportHistory("A", {}) == "ATT1:A:")
print("EXPORT OK")
