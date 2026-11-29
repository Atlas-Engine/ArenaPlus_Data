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
	built = 1795982358,
	builtText = "2026-11-29 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Klissang|spineshatter"] = { 3, 1, 35, 46 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Akaaii|spineshatter"] = { 7, 7, 23, 116 },
			["Setupxd|spineshatter"] = { 5, 9, -100, 101 },
			["Growthy|spineshatter"] = { 2, 6, -85, 101 },
			["Mblol|spineshatter"] = { 7, 1, 4, 130 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 130 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 165 },
			["Klissang|spineshatter"] = { 3, 1, 35, 46 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 12 },
			["Oldp|spineshatter"] = { 2, 0, 19, 87 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Akaaii|spineshatter"] = { 7, 7, 23, 116 },
			["Setupxd|spineshatter"] = { 5, 9, -100, 101 },
			["Growthy|spineshatter"] = { 2, 6, -85, 101 },
			["Mblol|spineshatter"] = { 7, 1, 4, 130 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 130 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 165 },
			["Klissang|spineshatter"] = { 3, 1, 35, 46 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 12 },
			["Oldp|spineshatter"] = { 2, 0, 19, 87 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Akaaii|spineshatter"] = { 7, 7, 23, 116 },
			["Setupxd|spineshatter"] = { 5, 9, -100, 101 },
			["Growthy|spineshatter"] = { 2, 6, -85, 101 },
			["Mblol|spineshatter"] = { 7, 1, 4, 130 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 130 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 165 },
			["Klissang|spineshatter"] = { 3, 1, 35, 46 },
			["Bimbolo|spineshatter"] = { 0, 2, -28, 12 },
			["Oldp|spineshatter"] = { 2, 0, 19, 87 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 1202 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 1206 },
			["Orcabrina|spineshatter"] = { 30, 14, 87, 1044 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 1045 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 1015 },
			["Сократ|anniversary"] = { 16, 10, 14, 1056 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 1245 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 1245 },
			["Bimbolo|spineshatter"] = { 8, 9, -5, 12 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 1065 },
			["Akaaii|spineshatter"] = { 7, 7, 23, 116 },
			["Setupxd|spineshatter"] = { 5, 9, -100, 101 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 1308 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 1319 },
			["Growthy|spineshatter"] = { 2, 6, -85, 101 },
			["Mblol|spineshatter"] = { 7, 1, 4, 130 },
			["Notagainqt|spineshatter"] = { 7, 1, 4, 130 },
			["Imzomba|spineshatter"] = { 3, 4, -26, 165 },
			["Rli|spineshatter"] = { 6, 1, -12, 1399 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 1397 },
			["Klissang|spineshatter"] = { 3, 1, 35, 46 },
			["Oldp|spineshatter"] = { 2, 0, 19, 87 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 1335 },
			["Invinciblexx|spineshatter"] = { 1, 0, 2, 1286 },
		},
	},
}

