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
	built = 1796961558,
	builtText = "2026-12-10 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 224 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 254 },
			["Clivv|spineshatter"] = { 10, 21, -104, 214 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 214 },
			["Palabola|spineshatter"] = { 17, 14, 197, 285 },
			["Lôlgroundit|spineshatter"] = { 14, 11, 53, 323 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 207 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 208 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 250 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 196 },
			["Izabelyrg|spineshatter"] = { 11, 5, 53, 195 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 252 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 251 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 249 },
			["Mblol|spineshatter"] = { 4, 6, -60, 209 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 208 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 250 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 323 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 285 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 333 },
			["Nutcracky|spineshatter"] = { 4, 0, 47, 349 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 224 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 254 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 195 },
			["Clivv|spineshatter"] = { 10, 21, -104, 214 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 214 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 323 },
			["Palabola|spineshatter"] = { 17, 14, 197, 285 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 465 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 483 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 249 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 207 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 380 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 208 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 250 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 196 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 252 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 371 },
			["Skullords|spineshatter"] = { 10, 1, 134, 375 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 251 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 424 },
			["Mblol|spineshatter"] = { 4, 6, -60, 209 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 208 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 250 },
			["Delivers|spineshatter"] = { 3, 6, -35, 488 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 349 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 323 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 434 },
			["Tìes|spineshatter"] = { 5, 3, -17, 435 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 285 },
			["Brubru|spineshatter"] = { 2, 2, -22, 567 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 333 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 528 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 224 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 254 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 195 },
			["Clivv|spineshatter"] = { 10, 21, -104, 214 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 214 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 323 },
			["Palabola|spineshatter"] = { 17, 14, 197, 285 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 465 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 483 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 249 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 207 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 380 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 208 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 250 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 196 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 252 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 371 },
			["Skullords|spineshatter"] = { 10, 1, 134, 375 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 251 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 424 },
			["Mblol|spineshatter"] = { 4, 6, -60, 209 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 208 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 250 },
			["Delivers|spineshatter"] = { 3, 6, -35, 488 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 349 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 323 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 434 },
			["Tìes|spineshatter"] = { 5, 3, -17, 435 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 285 },
			["Brubru|spineshatter"] = { 2, 2, -22, 567 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 333 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 528 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 1045 },
		},
	},
}

