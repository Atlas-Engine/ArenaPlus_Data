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
	built = 1795989558,
	builtText = "2026-11-29 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Primár|spineshatter"] = { 7, 2, -35, 38 },
			["Therín|spineshatter"] = { 7, 2, -14, 40 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 37 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 36 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 21 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Primár|spineshatter"] = { 8, 2, -32, 38 },
			["Therín|spineshatter"] = { 8, 2, -9, 40 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 105 },
			["Klissang|spineshatter"] = { 3, 1, 35, 166 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 132 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 37 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 36 },
			["Setupxd|spineshatter"] = { 0, 1, -13, 105 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 21 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Setupxd|spineshatter"] = { 5, 10, -113, 105 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 236 },
			["Primár|spineshatter"] = { 8, 2, -32, 38 },
			["Therín|spineshatter"] = { 8, 2, -9, 40 },
			["Growthy|spineshatter"] = { 2, 6, -85, 221 },
			["Mblol|spineshatter"] = { 7, 1, 4, 250 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 250 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 285 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 105 },
			["Klissang|spineshatter"] = { 3, 1, 35, 166 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 132 },
			["Oldp|spineshatter"] = { 2, 0, 19, 207 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 37 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 36 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 21 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Setupxd|spineshatter"] = { 5, 10, -113, 105 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 236 },
			["Primár|spineshatter"] = { 8, 2, -32, 38 },
			["Therín|spineshatter"] = { 8, 2, -9, 40 },
			["Growthy|spineshatter"] = { 2, 6, -85, 221 },
			["Mblol|spineshatter"] = { 7, 1, 4, 250 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 250 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 285 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 105 },
			["Klissang|spineshatter"] = { 3, 1, 35, 166 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 132 },
			["Oldp|spineshatter"] = { 2, 0, 19, 207 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 37 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 36 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 21 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 30, 14, 87, 1164 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 1165 },
			["Ellilol|thunderstrike"] = { 20, 18, -44, 1322 },
			["Shadøwsfall|thunderstrike"] = { 20, 18, -44, 1326 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 1135 },
			["Сократ|anniversary"] = { 16, 10, 14, 1176 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 1365 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 1365 },
			["Bimbolo|spineshatter"] = { 8, 9, -5, 132 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 1185 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 105 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 236 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 1428 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 1439 },
			["Primár|spineshatter"] = { 8, 2, -32, 38 },
			["Therín|spineshatter"] = { 8, 2, -9, 40 },
			["Growthy|spineshatter"] = { 2, 6, -85, 221 },
			["Mblol|spineshatter"] = { 7, 1, 4, 250 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 250 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 285 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 105 },
			["Klissang|spineshatter"] = { 3, 1, 35, 166 },
			["Oldp|spineshatter"] = { 2, 0, 19, 207 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 1406 },
			["Keepdistance|spineshatter"] = { 0, 1, -20, 37 },
			["Radamsa|spineshatter"] = { 0, 1, -20, 36 },
			["Soulmoo|spineshatter"] = { 1, 0, 4, 21 },
		},
	},
}

