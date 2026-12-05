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
	built = 1796432367,
	builtText = "2026-12-04 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 3, 6, -35, 36 },
			["Sustanøn|spineshatter"] = { 3, 6, -35, 36 },
			["Druidcoachx|spineshatter"] = { 5, 1, 37, 42 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 36 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 36 },
			["Primár|spineshatter"] = { 14, 12, -45, 91 },
			["Therín|spineshatter"] = { 14, 12, -36, 91 },
			["Brubru|spineshatter"] = { 11, 10, -23, 164 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 165 },
			["Skullords|spineshatter"] = { 8, 10, -98, 86 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 112 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 120 },
			["Druidcoachx|spineshatter"] = { 8, 2, 27, 42 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 143 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 105 },
			["Clivv|spineshatter"] = { 2, 2, 3, 105 },
			["Daisyqt|spineshatter"] = { 2, 2, 3, 105 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 96 },
			["Wooders|spineshatter"] = { 1, 0, 6, 96 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 36 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 36 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 42 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 246 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 245 },
			["Lorsh|spineshatter"] = { 12, 17, -118, 165 },
			["Brubru|spineshatter"] = { 12, 16, -87, 164 },
			["Primár|spineshatter"] = { 14, 12, -45, 91 },
			["Therín|spineshatter"] = { 14, 12, -36, 91 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 112 },
			["Skullords|spineshatter"] = { 11, 12, -118, 86 },
			["Quernx|spineshatter"] = { 18, 4, 0, 215 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 214 },
			["Mblol|spineshatter"] = { 11, 7, -27, 257 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 228 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 223 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 120 },
			["Delivers|spineshatter"] = { 6, 4, -1, 332 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 143 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 223 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 285 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 105 },
			["Clivv|spineshatter"] = { 2, 2, 3, 105 },
			["Daisyqt|spineshatter"] = { 2, 2, 3, 105 },
			["Nutcracky|spineshatter"] = { 0, 2, -18, 312 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 96 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 285 },
			["Wooders|spineshatter"] = { 1, 0, 6, 96 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 36 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 36 },
			["Brubru|spineshatter"] = { 15, 18, -105, 164 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 165 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 42 },
			["Mblol|spineshatter"] = { 24, 8, -37, 257 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 228 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 246 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 245 },
			["Primár|spineshatter"] = { 14, 12, -45, 91 },
			["Therín|spineshatter"] = { 14, 12, -36, 91 },
			["Skullords|spineshatter"] = { 11, 14, -143, 86 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 112 },
			["Quernx|spineshatter"] = { 18, 4, 0, 215 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 214 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 223 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 120 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 285 },
			["Delivers|spineshatter"] = { 6, 4, -1, 332 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 143 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 223 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 105 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 312 },
			["Clivv|spineshatter"] = { 2, 2, 3, 105 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 465 },
			["Daisyqt|spineshatter"] = { 2, 2, 3, 105 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 96 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 285 },
			["Wooders|spineshatter"] = { 1, 0, 6, 96 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 36 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 36 },
			["Brubru|spineshatter"] = { 15, 18, -105, 164 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 165 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 42 },
			["Mblol|spineshatter"] = { 24, 8, -37, 257 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 228 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 246 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 245 },
			["Primár|spineshatter"] = { 14, 12, -45, 91 },
			["Therín|spineshatter"] = { 14, 12, -36, 91 },
			["Skullords|spineshatter"] = { 11, 14, -143, 86 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 112 },
			["Quernx|spineshatter"] = { 18, 4, 0, 215 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 214 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 223 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 120 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 285 },
			["Delivers|spineshatter"] = { 6, 4, -1, 332 },
			["Iggysmalls|spineshatter"] = { 7, 3, 28, 1415 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 143 },
			["Riotx|spineshatter"] = { 7, 3, 19, 1415 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 223 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 105 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 312 },
			["Clivv|spineshatter"] = { 2, 2, 3, 105 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 465 },
			["Daisyqt|spineshatter"] = { 2, 2, 3, 105 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 96 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 285 },
			["Wooders|spineshatter"] = { 1, 0, 6, 96 },
		},
	},
}

