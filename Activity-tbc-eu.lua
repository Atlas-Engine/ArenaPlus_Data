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
	built = 1796950758,
	builtText = "2026-12-10 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Izabelyrg|spineshatter"] = { 11, 4, 67, 15 },
			["Clivv|spineshatter"] = { 3, 10, -56, 34 },
			["Daisyqt|spineshatter"] = { 3, 10, -56, 34 },
			["Daddybeast|spineshatter"] = { 8, 3, 68, 27 },
			["Moscuerta|spineshatter"] = { 8, 3, 18, 28 },
			["Mblol|spineshatter"] = { 4, 6, -60, 29 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 28 },
			["Carrÿ|spineshatter"] = { 1, 6, -75, 44 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 44 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 74 },
			["Clivv|spineshatter"] = { 10, 21, -104, 34 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 34 },
			["Palabola|spineshatter"] = { 17, 14, 197, 105 },
			["Lôlgroundit|spineshatter"] = { 14, 11, 53, 143 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 27 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 28 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 70 },
			["Izabelyrg|spineshatter"] = { 11, 5, 53, 15 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 72 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 71 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 69 },
			["Mblol|spineshatter"] = { 4, 6, -60, 29 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 28 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 70 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 143 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 105 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 153 },
			["Nutcracky|spineshatter"] = { 4, 0, 47, 169 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 44 },
			["Kugellblitz|spineshatter"] = { 18, 20, -44, 74 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 15 },
			["Clivv|spineshatter"] = { 10, 21, -104, 34 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 34 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 143 },
			["Palabola|spineshatter"] = { 17, 14, 197, 105 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 285 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 303 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 69 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 27 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 200 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 28 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 70 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 72 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 191 },
			["Skullords|spineshatter"] = { 10, 1, 134, 195 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 71 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 244 },
			["Mblol|spineshatter"] = { 4, 6, -60, 29 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 28 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 70 },
			["Delivers|spineshatter"] = { 3, 6, -35, 308 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 169 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 143 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 254 },
			["Tìes|spineshatter"] = { 5, 3, -17, 255 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 105 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 153 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 44 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 74 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 15 },
			["Clivv|spineshatter"] = { 10, 21, -104, 34 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 34 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 143 },
			["Palabola|spineshatter"] = { 17, 14, 197, 105 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 285 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 303 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 69 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 27 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 200 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 28 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 70 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 72 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 191 },
			["Skullords|spineshatter"] = { 10, 1, 134, 195 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 71 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 244 },
			["Mblol|spineshatter"] = { 4, 6, -60, 29 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 28 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 70 },
			["Delivers|spineshatter"] = { 3, 6, -35, 308 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 169 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 143 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 254 },
			["Tìes|spineshatter"] = { 5, 3, -17, 255 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 105 },
			["Brubru|spineshatter"] = { 2, 2, -22, 387 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 153 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 348 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 44 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 74 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 15 },
			["Clivv|spineshatter"] = { 10, 21, -104, 34 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 34 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 143 },
			["Palabola|spineshatter"] = { 17, 14, 197, 105 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 285 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 303 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 69 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 27 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 200 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 28 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 70 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 72 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 191 },
			["Skullords|spineshatter"] = { 10, 1, 134, 195 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 71 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 244 },
			["Mblol|spineshatter"] = { 4, 6, -60, 29 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 28 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 70 },
			["Delivers|spineshatter"] = { 3, 6, -35, 308 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 169 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 143 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 254 },
			["Tìes|spineshatter"] = { 5, 3, -17, 255 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 105 },
			["Brubru|spineshatter"] = { 2, 2, -22, 387 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 153 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 348 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 865 },
		},
	},
}

