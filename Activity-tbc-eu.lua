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
	built = 1796435976,
	builtText = "2026-12-04 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Daisyqt|spineshatter"] = { 5, 5, 16, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 96 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 97 },
			["Primár|spineshatter"] = { 14, 12, -45, 151 },
			["Therín|spineshatter"] = { 14, 12, -36, 152 },
			["Izabelyrg|spineshatter"] = { 11, 5, 24, 173 },
			["Clivv|spineshatter"] = { 7, 7, 19, 63 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 49 },
			["Druidcoachx|spineshatter"] = { 8, 2, 27, 102 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 166 },
			["Skullords|spineshatter"] = { 4, 1, 22, 147 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 143 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 156 },
			["Wooders|spineshatter"] = { 1, 0, 6, 157 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 96 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 97 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 102 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 306 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 305 },
			["Primár|spineshatter"] = { 14, 12, -45, 151 },
			["Therín|spineshatter"] = { 14, 12, -36, 152 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 173 },
			["Skullords|spineshatter"] = { 11, 12, -118, 147 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 274 },
			["Brubru|spineshatter"] = { 11, 10, -23, 224 },
			["Lorsh|spineshatter"] = { 11, 10, -32, 225 },
			["Mblol|spineshatter"] = { 11, 7, -27, 318 },
			["Notagainqt|spineshatter"] = { 11, 7, -27, 288 },
			["Quernx|spineshatter"] = { 14, 2, 19, 275 },
			["Clivv|spineshatter"] = { 7, 7, 19, 63 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 49 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 283 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 180 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 203 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 283 },
			["Darkmid|spineshatter"] = { 4, 2, 27, 346 },
			["Panicspank|spineshatter"] = { 1, 5, -65, 166 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 143 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 156 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 346 },
			["Wooders|spineshatter"] = { 1, 0, 6, 157 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 96 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 97 },
			["Brubru|spineshatter"] = { 15, 18, -105, 224 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 225 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 102 },
			["Mblol|spineshatter"] = { 24, 8, -37, 318 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 288 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 306 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 305 },
			["Primár|spineshatter"] = { 14, 12, -45, 151 },
			["Therín|spineshatter"] = { 14, 12, -36, 152 },
			["Skullords|spineshatter"] = { 11, 14, -143, 147 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 173 },
			["Quernx|spineshatter"] = { 18, 4, 0, 275 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 274 },
			["Clivv|spineshatter"] = { 7, 7, 19, 63 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 49 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 283 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 180 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 346 },
			["Delivers|spineshatter"] = { 6, 4, -1, 392 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 203 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 283 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 166 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 372 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 526 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 143 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 156 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 346 },
			["Wooders|spineshatter"] = { 1, 0, 6, 157 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 19, 19, -18, 96 },
			["Sustanøn|spineshatter"] = { 19, 19, -18, 97 },
			["Brubru|spineshatter"] = { 15, 18, -105, 224 },
			["Lorsh|spineshatter"] = { 15, 18, -125, 225 },
			["Druidcoachx|spineshatter"] = { 21, 11, 31, 102 },
			["Mblol|spineshatter"] = { 24, 8, -37, 318 },
			["Notagainqt|spineshatter"] = { 24, 8, -36, 288 },
			["Hanmeimei|spineshatter"] = { 18, 12, 23, 306 },
			["Trongodx|spineshatter"] = { 18, 12, 109, 305 },
			["Primár|spineshatter"] = { 14, 12, -45, 151 },
			["Therín|spineshatter"] = { 14, 12, -36, 152 },
			["Skullords|spineshatter"] = { 11, 14, -143, 147 },
			["Izabelyrg|spineshatter"] = { 15, 8, 3, 173 },
			["Quernx|spineshatter"] = { 18, 4, 0, 275 },
			["Stupidänimal|spineshatter"] = { 18, 4, -1, 274 },
			["Clivv|spineshatter"] = { 7, 7, 19, 63 },
			["Daisyqt|spineshatter"] = { 7, 7, 19, 49 },
			["Davedosx|spineshatter"] = { 7, 5, 4, 283 },
			["Pinkwidow|spineshatter"] = { 11, 1, 79, 180 },
			["Darkmid|spineshatter"] = { 4, 6, -13, 346 },
			["Delivers|spineshatter"] = { 6, 4, -1, 392 },
			["Moscuerta|spineshatter"] = { 3, 7, -48, 203 },
			["Systemhack|spineshatter"] = { 3, 7, -70, 283 },
			["Panicspank|spineshatter"] = { 1, 6, -76, 166 },
			["Nutcracky|spineshatter"] = { 4, 2, 43, 372 },
			["Crúyff|spineshatter"] = { 0, 4, -42, 526 },
			["Rokhnar|spineshatter"] = { 1, 3, -14, 143 },
			["Sugarbabe|spineshatter"] = { 1, 0, 6, 156 },
			["Thadoraa|spineshatter"] = { 0, 1, -18, 346 },
			["Wooders|spineshatter"] = { 1, 0, 6, 157 },
		},
	},
}

