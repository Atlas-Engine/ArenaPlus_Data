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
	built = 1796504365,
	builtText = "2026-12-05 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 6, 3, 26, 2 },
			["Panicspank|spineshatter"] = { 5, 1, 9, 45 },
			["Aethèl|spineshatter"] = { 1, 0, 2, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 3, 31, 2 },
			["Panicspank|spineshatter"] = { 5, 1, 9, 45 },
			["Aethèl|spineshatter"] = { 1, 0, 2, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 3, 31, 2 },
			["Panicspank|spineshatter"] = { 5, 1, 9, 45 },
			["Aethèl|spineshatter"] = { 1, 0, 2, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 3, 31, 2 },
			["Panicspank|spineshatter"] = { 5, 1, 9, 45 },
			["Aethèl|spineshatter"] = { 1, 0, 2, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 1236 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 1236 },
			["Skullords|spineshatter"] = { 15, 13, -67, 2 },
			["Primár|spineshatter"] = { 14, 12, -45, 1291 },
			["Therín|spineshatter"] = { 14, 12, -36, 1291 },
			["Brubru|spineshatter"] = { 11, 10, -23, 1364 },
			["Druidcoachx|spineshatter"] = { 14, 7, 35, 1242 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 1365 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 1312 },
			["Clivv|spineshatter"] = { 7, 7, 19, 1203 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 1189 },
			["Panicspank|spineshatter"] = { 6, 6, -56, 45 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 1320 },
			["Quernx|spineshatter"] = { 10, 2, -5, 1415 },
			["Stupidänimal|spineshatter"] = { 10, 2, -6, 1414 },
			["Davedosx|spineshatter"] = { 6, 5, -5, 1423 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 1343 },
			["Systemhack|spineshatter"] = { 3, 6, -59, 1423 },
			["Notagainqt|spineshatter"] = { 3, 2, -2, 1428 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 1283 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 1125 },
			["Vanty|spineshatter"] = { 0, 2, -20, 1125 },
			["Aethèl|spineshatter"] = { 1, 0, 2, 45 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 1296 },
			["Wooders|spineshatter"] = { 1, 0, 6, 1296 },
		},
	},
}

