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
	built = 1796957959,
	builtText = "2026-12-10 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 136 },
			["Izabelyrg|spineshatter"] = { 11, 4, 67, 135 },
			["Clivv|spineshatter"] = { 3, 10, -56, 154 },
			["Daisyqt|spineshatter"] = { 3, 10, -56, 154 },
			["Daddybeast|spineshatter"] = { 8, 3, 68, 147 },
			["Moscuerta|spineshatter"] = { 8, 3, 18, 148 },
			["Mblol|spineshatter"] = { 4, 6, -60, 149 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 148 },
			["Carrÿ|spineshatter"] = { 1, 6, -75, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 164 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 194 },
			["Izabelyrg|spineshatter"] = { 18, 14, -1, 135 },
			["Clivv|spineshatter"] = { 10, 21, -104, 154 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 154 },
			["Palabola|spineshatter"] = { 17, 14, 197, 225 },
			["Lôlgroundit|spineshatter"] = { 14, 11, 53, 263 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 147 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 148 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 190 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 136 },
			["Iogaila|spineshatter"] = { 7, 9, 9, 320 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 192 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 311 },
			["Skullords|spineshatter"] = { 10, 1, 134, 315 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 191 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 189 },
			["Mblol|spineshatter"] = { 4, 6, -60, 149 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 148 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 190 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 263 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 225 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 273 },
			["Nutcracky|spineshatter"] = { 4, 0, 47, 289 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 164 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 194 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 135 },
			["Clivv|spineshatter"] = { 10, 21, -104, 154 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 154 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 263 },
			["Palabola|spineshatter"] = { 17, 14, 197, 225 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 405 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 423 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 189 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 147 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 320 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 148 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 190 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 136 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 192 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 311 },
			["Skullords|spineshatter"] = { 10, 1, 134, 315 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 191 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 364 },
			["Mblol|spineshatter"] = { 4, 6, -60, 149 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 148 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 190 },
			["Delivers|spineshatter"] = { 3, 6, -35, 428 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 289 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 263 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 374 },
			["Tìes|spineshatter"] = { 5, 3, -17, 375 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 225 },
			["Brubru|spineshatter"] = { 2, 2, -22, 507 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 273 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 468 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 164 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 194 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 135 },
			["Clivv|spineshatter"] = { 10, 21, -104, 154 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 154 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 263 },
			["Palabola|spineshatter"] = { 17, 14, 197, 225 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 405 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 423 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 189 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 147 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 320 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 148 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 190 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 136 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 192 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 311 },
			["Skullords|spineshatter"] = { 10, 1, 134, 315 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 191 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 364 },
			["Mblol|spineshatter"] = { 4, 6, -60, 149 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 148 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 190 },
			["Delivers|spineshatter"] = { 3, 6, -35, 428 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 289 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 263 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 374 },
			["Tìes|spineshatter"] = { 5, 3, -17, 375 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 225 },
			["Brubru|spineshatter"] = { 2, 2, -22, 507 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 273 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 468 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 985 },
		},
	},
}

