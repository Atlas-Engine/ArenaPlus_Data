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
	built = 1795985962,
	builtText = "2026-11-29 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Blazedx|spineshatter"] = { 3, 1, 35, 45 },
			["Primár|spineshatter"] = { 1, 0, 3, 45 },
			["Setupxd|spineshatter"] = { 0, 1, -13, 45 },
			["Therín|spineshatter"] = { 1, 0, 5, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Akaaii|spineshatter"] = { 3, 5, -3, 177 },
			["Growthy|spineshatter"] = { 2, 6, -85, 161 },
			["Setupxd|spineshatter"] = { 2, 6, -69, 45 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 45 },
			["Klissang|spineshatter"] = { 3, 1, 35, 106 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 72 },
			["Oldp|spineshatter"] = { 2, 0, 19, 147 },
			["Primár|spineshatter"] = { 1, 0, 3, 45 },
			["Therín|spineshatter"] = { 1, 0, 5, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Setupxd|spineshatter"] = { 5, 10, -113, 45 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 177 },
			["Growthy|spineshatter"] = { 2, 6, -85, 161 },
			["Mblol|spineshatter"] = { 7, 1, 4, 191 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 190 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 225 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 45 },
			["Klissang|spineshatter"] = { 3, 1, 35, 106 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 72 },
			["Oldp|spineshatter"] = { 2, 0, 19, 147 },
			["Primár|spineshatter"] = { 1, 0, 3, 45 },
			["Therín|spineshatter"] = { 1, 0, 5, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Setupxd|spineshatter"] = { 5, 10, -113, 45 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 177 },
			["Growthy|spineshatter"] = { 2, 6, -85, 161 },
			["Mblol|spineshatter"] = { 7, 1, 4, 191 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 190 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 225 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 45 },
			["Klissang|spineshatter"] = { 3, 1, 35, 106 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 72 },
			["Oldp|spineshatter"] = { 2, 0, 19, 147 },
			["Primár|spineshatter"] = { 1, 0, 3, 45 },
			["Therín|spineshatter"] = { 1, 0, 5, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 30, 14, 87, 1105 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 1105 },
			["Ellilol|thunderstrike"] = { 20, 18, -44, 1262 },
			["Shadøwsfall|thunderstrike"] = { 20, 18, -44, 1266 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 1075 },
			["Сократ|anniversary"] = { 16, 10, 14, 1116 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 1305 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 1305 },
			["Bimbolo|spineshatter"] = { 8, 9, -5, 72 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 1125 },
			["Setupxd|spineshatter"] = { 5, 10, -113, 45 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 177 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 1368 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 1379 },
			["Growthy|spineshatter"] = { 2, 6, -85, 161 },
			["Mblol|spineshatter"] = { 7, 1, 4, 191 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 190 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 225 },
			["Blazedx|spineshatter"] = { 3, 1, 35, 45 },
			["Klissang|spineshatter"] = { 3, 1, 35, 106 },
			["Oldp|spineshatter"] = { 2, 0, 19, 147 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 1395 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 1346 },
			["Primár|spineshatter"] = { 1, 0, 3, 45 },
			["Therín|spineshatter"] = { 1, 0, 5, 45 },
		},
	},
}

