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
	built = 1796968758,
	builtText = "2026-12-11 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 316 },
			["Izabelyrg|spineshatter"] = { 11, 4, 67, 315 },
			["Clivv|spineshatter"] = { 3, 10, -56, 334 },
			["Daisyqt|spineshatter"] = { 3, 10, -56, 334 },
			["Daddybeast|spineshatter"] = { 8, 3, 68, 327 },
			["Moscuerta|spineshatter"] = { 8, 3, 18, 328 },
			["Mblol|spineshatter"] = { 4, 6, -60, 329 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 328 },
			["Carrÿ|spineshatter"] = { 1, 6, -75, 344 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 344 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 374 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 315 },
			["Clivv|spineshatter"] = { 10, 21, -104, 334 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 334 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 443 },
			["Palabola|spineshatter"] = { 17, 14, 197, 405 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 585 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 603 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 369 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 327 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 500 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 328 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 370 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 316 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 372 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 491 },
			["Skullords|spineshatter"] = { 10, 1, 134, 495 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 371 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 544 },
			["Mblol|spineshatter"] = { 4, 6, -60, 329 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 328 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 370 },
			["Delivers|spineshatter"] = { 3, 6, -35, 608 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 469 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 443 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 554 },
			["Tìes|spineshatter"] = { 5, 3, -17, 555 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 405 },
			["Brubru|spineshatter"] = { 2, 2, -22, 687 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 453 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 648 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 344 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 374 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 315 },
			["Clivv|spineshatter"] = { 10, 21, -104, 334 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 334 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 443 },
			["Palabola|spineshatter"] = { 17, 14, 197, 405 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 585 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 603 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 369 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 327 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 500 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 328 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 370 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 316 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 372 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 491 },
			["Skullords|spineshatter"] = { 10, 1, 134, 495 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 371 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 544 },
			["Mblol|spineshatter"] = { 4, 6, -60, 329 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 328 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 370 },
			["Delivers|spineshatter"] = { 3, 6, -35, 608 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 469 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 443 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 554 },
			["Tìes|spineshatter"] = { 5, 3, -17, 555 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 405 },
			["Brubru|spineshatter"] = { 2, 2, -22, 687 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 453 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 648 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 1165 },
		},
	},
}

