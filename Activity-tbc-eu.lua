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
	built = 1796500769,
	builtText = "2026-12-05 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 1, 0, 5, 2 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 1, 0, 5, 2 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 1, 0, 5, 2 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skullords|spineshatter"] = { 1, 0, 5, 2 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 1176 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 1176 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 1182 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 1386 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 1385 },
			["Primár|spineshatter"] = { 14, 12, -45, 1231 },
			["Therín|spineshatter"] = { 14, 12, -36, 1231 },
			["Skullords|spineshatter"] = { 12, 12, -113, 2 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 1253 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 1354 },
			["Brubru|spineshatter"] = { 11, 10, -23, 1304 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 1305 },
			["Mblol|spineshatter"] = { 11, 7, -27, 1397 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 1368 },
			["Quernx|spineshatter"] = { 14, 2, 19, 1355 },
			["Clivv|spineshatter"] = { 7, 7, 19, 1143 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 1129 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 1363 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 1260 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 1283 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 1363 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 1425 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 1245 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 1223 },
			["Lilvanty|spineshatter"] = { 1, 1, -16, 1065 },
			["Vanty|spineshatter"] = { 0, 2, -20, 1065 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 1236 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 1425 },
			["Wooders|spineshatter"] = { 1, 0, 6, 1236 },
		},
	},
}

