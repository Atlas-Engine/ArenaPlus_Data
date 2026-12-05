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
	built = 1796493558,
	builtText = "2026-12-05 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 1056 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 1056 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 1061 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 1266 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 1265 },
			["Brubru|spineshatter"] = { 12, 17, -102, 1183 },
			["Lorsh|spineshatter"] = { 12, 17, -118, 1185 },
			["Primár|spineshatter"] = { 14, 12, -45, 1111 },
			["Therín|spineshatter"] = { 14, 12, -36, 1111 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 1132 },
			["Skullords|spineshatter"] = { 11, 12, -118, 1106 },
			["Quernx|spineshatter"] = { 18, 4, 0, 1235 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 1234 },
			["Mblol|spineshatter"] = { 11, 7, -27, 1277 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 1248 },
			["Clivv|spineshatter"] = { 7, 7, 19, 1022 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 1009 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 1243 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 1140 },
			["Delivers|spineshatter"] = { 6, 4, -1, 1352 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 1163 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 1243 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 1305 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 1332 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 1125 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 1103 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 945 },
			["Vanty|spineshatter"] = { 0, 2, -20, 945 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 1116 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 1305 },
			["Wooders|spineshatter"] = { 1, 0, 6, 1116 },
		},
	},
}

