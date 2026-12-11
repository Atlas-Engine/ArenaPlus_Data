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
	built = 1796947161,
	builtText = "2026-12-10 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 14 },
			["Palabola|spineshatter"] = { 17, 14, 197, 45 },
			["Carrÿ|spineshatter"] = { 16, 14, -2, 45 },
			["Clivv|spineshatter"] = { 7, 11, -48, 45 },
			["Daisyqt|spineshatter"] = { 7, 11, -48, 45 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 10 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 12 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 11 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 9 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 10 },
			["Daddybeast|spineshatter"] = { 5, 1, 60, 45 },
			["Moscuerta|spineshatter"] = { 5, 1, 27, 45 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 45 },
			["Izabelyrg|spineshatter"] = { 0, 1, -14, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 14 },
			["Palabola|spineshatter"] = { 17, 14, 197, 45 },
			["Carrÿ|spineshatter"] = { 16, 14, -2, 45 },
			["Lôlgroundit|spineshatter"] = { 14, 11, 53, 84 },
			["Clivv|spineshatter"] = { 7, 11, -48, 45 },
			["Daisyqt|spineshatter"] = { 7, 11, -48, 45 },
			["Izabelyrg|spineshatter"] = { 7, 10, -68, 45 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 10 },
			["Iogaila|spineshatter"] = { 7, 9, 9, 140 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 12 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 131 },
			["Skullords|spineshatter"] = { 10, 1, 134, 135 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 11 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 9 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 10 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 83 },
			["Daddybeast|spineshatter"] = { 5, 1, 60, 45 },
			["Moscuerta|spineshatter"] = { 5, 1, 27, 45 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 45 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 93 },
			["Nutcracky|spineshatter"] = { 4, 0, 47, 109 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 14 },
			["Carrÿ|spineshatter"] = { 28, 17, 83, 45 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 84 },
			["Palabola|spineshatter"] = { 17, 14, 197, 45 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 225 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 243 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 9 },
			["Clivv|spineshatter"] = { 7, 11, -48, 45 },
			["Daisyqt|spineshatter"] = { 7, 11, -48, 45 },
			["Izabelyrg|spineshatter"] = { 8, 10, -60, 45 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 140 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 10 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 12 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 131 },
			["Skullords|spineshatter"] = { 10, 1, 134, 135 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 11 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 184 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 10 },
			["Delivers|spineshatter"] = { 3, 6, -35, 248 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 109 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 83 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 194 },
			["Tìes|spineshatter"] = { 5, 3, -17, 195 },
			["Daddybeast|spineshatter"] = { 5, 1, 60, 45 },
			["Moscuerta|spineshatter"] = { 5, 1, 27, 45 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 45 },
			["Brubru|spineshatter"] = { 2, 2, -22, 327 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 93 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 288 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 14 },
			["Carrÿ|spineshatter"] = { 28, 17, 83, 45 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 84 },
			["Palabola|spineshatter"] = { 17, 14, 197, 45 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 225 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 243 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 9 },
			["Clivv|spineshatter"] = { 7, 11, -48, 45 },
			["Daisyqt|spineshatter"] = { 7, 11, -48, 45 },
			["Izabelyrg|spineshatter"] = { 8, 10, -60, 45 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 140 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 10 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 12 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 131 },
			["Skullords|spineshatter"] = { 10, 1, 134, 135 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 11 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 184 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 10 },
			["Delivers|spineshatter"] = { 3, 6, -35, 248 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 109 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 83 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 194 },
			["Tìes|spineshatter"] = { 5, 3, -17, 195 },
			["Daddybeast|spineshatter"] = { 5, 1, 60, 45 },
			["Moscuerta|spineshatter"] = { 5, 1, 27, 45 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 45 },
			["Brubru|spineshatter"] = { 2, 2, -22, 327 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 93 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 288 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 14 },
			["Carrÿ|spineshatter"] = { 28, 17, 83, 45 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 84 },
			["Palabola|spineshatter"] = { 17, 14, 197, 45 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 225 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 243 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 9 },
			["Clivv|spineshatter"] = { 7, 11, -48, 45 },
			["Daisyqt|spineshatter"] = { 7, 11, -48, 45 },
			["Izabelyrg|spineshatter"] = { 8, 10, -60, 45 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 140 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 10 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 12 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 131 },
			["Skullords|spineshatter"] = { 10, 1, 134, 135 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 11 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 184 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 10 },
			["Delivers|spineshatter"] = { 3, 6, -35, 248 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 109 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 83 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 194 },
			["Tìes|spineshatter"] = { 5, 3, -17, 195 },
			["Daddybeast|spineshatter"] = { 5, 1, 60, 45 },
			["Moscuerta|spineshatter"] = { 5, 1, 27, 45 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 45 },
			["Brubru|spineshatter"] = { 2, 2, -22, 327 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 93 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 288 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 805 },
		},
	},
}

