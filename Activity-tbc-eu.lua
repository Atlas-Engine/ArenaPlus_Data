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
	built = 1796507962,
	builtText = "2026-12-05 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 3, 31, 62 },
			["Panicspank|spineshatter"] = { 5, 1, 9, 105 },
			["Aethèl|spineshatter"] = { 1, 0, 2, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 3, 31, 62 },
			["Panicspank|spineshatter"] = { 5, 1, 9, 105 },
			["Aethèl|spineshatter"] = { 1, 0, 2, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 7, 3, 31, 62 },
			["Panicspank|spineshatter"] = { 5, 1, 9, 105 },
			["Aethèl|spineshatter"] = { 1, 0, 2, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 1296 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 1296 },
			["Skullords|spineshatter"] = { 15, 13, -67, 62 },
			["Primár|spineshatter"] = { 14, 12, -45, 1351 },
			["Therín|spineshatter"] = { 14, 12, -36, 1351 },
			["Brubru|spineshatter"] = { 11, 10, -23, 1424 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 1425 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 1372 },
			["Clivv|spineshatter"] = { 7, 7, 19, 1263 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 1249 },
			["Panicspank|spineshatter"] = { 6, 6, -56, 105 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 1380 },
			["Druidcoachx|spineshatter"] = { 8, 2, 27, 1301 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 1403 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 1343 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 1185 },
			["Vanty|spineshatter"] = { 0, 2, -20, 1185 },
			["Aethèl|spineshatter"] = { 1, 0, 2, 105 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 1356 },
			["Wooders|spineshatter"] = { 1, 0, 6, 1356 },
		},
	},
}

