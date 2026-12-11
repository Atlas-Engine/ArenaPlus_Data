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
	built = 1796954362,
	builtText = "2026-12-10 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 104 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 135 },
			["Clivv|spineshatter"] = { 10, 21, -104, 94 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 94 },
			["Palabola|spineshatter"] = { 17, 14, 197, 165 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 87 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 88 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 130 },
			["Izabelyrg|spineshatter"] = { 11, 5, 53, 75 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 132 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 131 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 129 },
			["Mblol|spineshatter"] = { 4, 6, -60, 89 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 88 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 131 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 22, 21, -40, 104 },
			["Kugellblitz|spineshatter"] = { 18, 20, -44, 135 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 75 },
			["Clivv|spineshatter"] = { 10, 21, -104, 94 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 94 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 204 },
			["Palabola|spineshatter"] = { 17, 14, 197, 165 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 345 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 129 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 87 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 260 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 88 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 130 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 132 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 251 },
			["Skullords|spineshatter"] = { 10, 1, 134, 255 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 131 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 304 },
			["Mblol|spineshatter"] = { 4, 6, -60, 89 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 88 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 131 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 229 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 203 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 314 },
			["Tìes|spineshatter"] = { 5, 3, -17, 315 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 165 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 213 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 104 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 135 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 75 },
			["Clivv|spineshatter"] = { 10, 21, -104, 94 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 94 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 204 },
			["Palabola|spineshatter"] = { 17, 14, 197, 165 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 345 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 363 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 129 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 87 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 260 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 88 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 130 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 132 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 251 },
			["Skullords|spineshatter"] = { 10, 1, 134, 255 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 131 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 304 },
			["Mblol|spineshatter"] = { 4, 6, -60, 89 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 88 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 131 },
			["Delivers|spineshatter"] = { 3, 6, -35, 368 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 229 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 203 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 314 },
			["Tìes|spineshatter"] = { 5, 3, -17, 315 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 165 },
			["Brubru|spineshatter"] = { 2, 2, -22, 447 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 213 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 408 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 104 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 135 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 75 },
			["Clivv|spineshatter"] = { 10, 21, -104, 94 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 94 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 204 },
			["Palabola|spineshatter"] = { 17, 14, 197, 165 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 345 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 363 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 129 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 87 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 260 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 88 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 130 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 132 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 251 },
			["Skullords|spineshatter"] = { 10, 1, 134, 255 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 131 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 304 },
			["Mblol|spineshatter"] = { 4, 6, -60, 89 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 88 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 131 },
			["Delivers|spineshatter"] = { 3, 6, -35, 368 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 229 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 203 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 314 },
			["Tìes|spineshatter"] = { 5, 3, -17, 315 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 165 },
			["Brubru|spineshatter"] = { 2, 2, -22, 447 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 213 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 408 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 925 },
		},
	},
}

