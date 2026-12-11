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
	built = 1796965160,
	builtText = "2026-12-10 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 284 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 314 },
			["Clivv|spineshatter"] = { 10, 21, -104, 274 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 274 },
			["Palabola|spineshatter"] = { 17, 14, 197, 345 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 267 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 268 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 310 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 256 },
			["Izabelyrg|spineshatter"] = { 11, 5, 53, 255 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 312 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 311 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 309 },
			["Mblol|spineshatter"] = { 4, 6, -60, 269 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 268 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 310 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 284 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 314 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 255 },
			["Clivv|spineshatter"] = { 10, 21, -104, 274 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 274 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 384 },
			["Palabola|spineshatter"] = { 17, 14, 197, 345 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 525 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 543 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 309 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 267 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 440 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 268 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 310 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 256 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 312 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 431 },
			["Skullords|spineshatter"] = { 10, 1, 134, 435 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 311 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 484 },
			["Mblol|spineshatter"] = { 4, 6, -60, 269 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 268 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 310 },
			["Delivers|spineshatter"] = { 3, 6, -35, 548 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 409 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 383 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 494 },
			["Tìes|spineshatter"] = { 5, 3, -17, 495 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 345 },
			["Brubru|spineshatter"] = { 2, 2, -22, 627 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 393 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 588 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 284 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 314 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 255 },
			["Clivv|spineshatter"] = { 10, 21, -104, 274 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 274 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 384 },
			["Palabola|spineshatter"] = { 17, 14, 197, 345 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 525 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 543 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 309 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 267 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 440 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 268 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 310 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 256 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 312 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 431 },
			["Skullords|spineshatter"] = { 10, 1, 134, 435 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 311 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 484 },
			["Mblol|spineshatter"] = { 4, 6, -60, 269 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 268 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 310 },
			["Delivers|spineshatter"] = { 3, 6, -35, 548 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 409 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 383 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 494 },
			["Tìes|spineshatter"] = { 5, 3, -17, 495 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 345 },
			["Brubru|spineshatter"] = { 2, 2, -22, 627 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 393 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 588 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 1105 },
		},
	},
}

