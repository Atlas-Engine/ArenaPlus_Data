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
	built = 1796497162,
	builtText = "2026-12-05 01:59 PM",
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
			["Orcabrina|spineshatter"] = { 19, 19, -18, 1116 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 1116 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 1121 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 1326 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 1325 },
			["Lorsh|spineshatter"] = { 12, 17, -118, 1245 },
			["Brubru|spineshatter"] = { 12, 16, -87, 1244 },
			["Primár|spineshatter"] = { 14, 12, -45, 1171 },
			["Therín|spineshatter"] = { 14, 12, -36, 1171 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 1192 },
			["Skullords|spineshatter"] = { 11, 12, -118, 1166 },
			["Quernx|spineshatter"] = { 18, 4, 0, 1295 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 1294 },
			["Mblol|spineshatter"] = { 11, 7, -27, 1337 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 1308 },
			["Clivv|spineshatter"] = { 7, 7, 19, 1083 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 1069 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 1303 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 1200 },
			["Delivers|spineshatter"] = { 6, 4, -1, 1412 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 1223 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 1303 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 1365 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 1185 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 1163 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 1005 },
			["Nutcracky|spineshatter"] = { 0, 2, -18, 1392 },
			["Vanty|spineshatter"] = { 0, 2, -20, 1005 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 1176 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 1365 },
			["Wooders|spineshatter"] = { 1, 0, 6, 1176 },
		},
	},
}

