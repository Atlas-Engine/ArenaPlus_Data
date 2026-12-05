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
	built = 1796489960,
	builtText = "2026-12-05 11:59 AM",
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
			["Orcabrina|spineshatter"] = { 19, 19, -18, 996 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 996 },
			["Brubru|spineshatter"] = { 15, 17, -90, 1123 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 1001 },
			["Lorsh|spineshatter"] = { 15, 17, -109, 1125 },
			["Mblol|spineshatter"] = { 24, 7, -14, 1217 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 1206 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 1205 },
			["Primár|spineshatter"] = { 14, 12, -45, 1051 },
			["Therín|spineshatter"] = { 14, 12, -36, 1051 },
			["Skullords|spineshatter"] = { 11, 14, -143, 1046 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 1072 },
			["Quernx|spineshatter"] = { 18, 4, 0, 1175 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 1174 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 1188 },
			["Clivv|spineshatter"] = { 7, 7, 19, 963 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 949 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 1183 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 1080 },
			["Delivers|spineshatter"] = { 6, 4, -1, 1292 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 1103 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 1183 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 1065 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 1245 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 1272 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 1425 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 1043 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 885 },
			["Vanty|spineshatter"] = { 0, 2, -20, 885 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 1056 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 1245 },
			["Wooders|spineshatter"] = { 1, 0, 6, 1056 },
		},
	},
}

