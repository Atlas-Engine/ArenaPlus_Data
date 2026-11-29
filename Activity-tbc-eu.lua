-- Who has been playing, written by tools\UpdateActivity.ps1. Do not edit by hand.
--
-- Built from the activity log the ladder pass keeps, which records a row each
-- time a character's win or loss count moves between two polls. It costs no
-- requests: every figure here was already paid for by that pass.
--
-- Keyed by the display name exactly as the leaderboard carries it, joined to
-- the log on the generator's side. Do NOT lowercase a name to look it up:
-- Lua's :lower() folds only A-Z and would miss every accented character.
--
-- [hours][bracket]["Name|realm"] = { won, lost, rating moved, minutes ago }
--
-- "Minutes ago" counts back from `built` below, not from now, and it is when
-- the character was last SEEN to have played rather than when they played.
-- The ladder is polled on a timer, so a game is noticed at the next poll --
-- accurate to fifteen minutes on Mists and to the hour on Anniversary.
ArenaPlusData = ArenaPlusData or {}
local ns = ArenaPlusData

ns.ACTIVITY_BY_REGION = ns.ACTIVITY_BY_REGION or {}

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1795993160,
	builtText = "2026-11-29 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Primár|spineshatter"] = { 8, 2, -32, 98 },
			["Therín|spineshatter"] = { 8, 2, -9, 100 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 165 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 97 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 96 },
			["Setupxd|spineshatter"] = { 0, 1, -13, 165 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 81 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Setupxd|spineshatter"] = { 5, 10, -113, 165 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 297 },
			["Primár|spineshatter"] = { 8, 2, -32, 98 },
			["Therín|spineshatter"] = { 8, 2, -9, 100 },
			["Growthy|spineshatter"] = { 2, 6, -85, 281 },
			["Mblol|spineshatter"] = { 7, 1, 4, 311 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 310 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 345 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 165 },
			["Klissang|spineshatter"] = { 3, 1, 35, 226 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 192 },
			["Oldp|spineshatter"] = { 2, 0, 19, 267 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 97 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 96 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 81 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Setupxd|spineshatter"] = { 5, 10, -113, 165 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 297 },
			["Primár|spineshatter"] = { 8, 2, -32, 98 },
			["Therín|spineshatter"] = { 8, 2, -9, 100 },
			["Growthy|spineshatter"] = { 2, 6, -85, 281 },
			["Mblol|spineshatter"] = { 7, 1, 4, 311 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 310 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 345 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 165 },
			["Klissang|spineshatter"] = { 3, 1, 35, 226 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 192 },
			["Oldp|spineshatter"] = { 2, 0, 19, 267 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 97 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 96 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 81 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 30, 14, 87, 1225 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 1225 },
			["Ellilol|thunderstrike"] = { 20, 18, -44, 1382 },
			["Shadøwsfall|thunderstrike"] = { 20, 18, -44, 1386 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 1195 },
			["Сократ|anniversary"] = { 16, 10, 14, 1236 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 1425 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 1425 },
			["Bimbolo|spineshatter"] = { 8, 9, -5, 192 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 1245 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 165 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 297 },
			["Primár|spineshatter"] = { 8, 2, -32, 98 },
			["Therín|spineshatter"] = { 8, 2, -9, 100 },
			["Growthy|spineshatter"] = { 2, 6, -85, 281 },
			["Mblol|spineshatter"] = { 7, 1, 4, 311 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 310 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 345 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 165 },
			["Klissang|spineshatter"] = { 3, 1, 35, 226 },
			["Oldp|spineshatter"] = { 2, 0, 19, 267 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 97 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 96 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 81 },
		},
	},
}

