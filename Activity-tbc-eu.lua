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
	built = 1796972356,
	builtText = "2026-12-11 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 404 },
			["Kugellblitz|spineshatter"] = { 18, 20, -44, 434 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 375 },
			["Clivv|spineshatter"] = { 10, 21, -104, 394 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 394 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 503 },
			["Palabola|spineshatter"] = { 17, 14, 197, 465 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 645 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 663 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 429 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 387 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 560 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 388 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 430 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 375 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 432 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 551 },
			["Skullords|spineshatter"] = { 10, 1, 134, 555 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 431 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 604 },
			["Mblol|spineshatter"] = { 4, 6, -60, 389 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 388 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 430 },
			["Delivers|spineshatter"] = { 3, 6, -35, 668 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 529 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 502 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 614 },
			["Tìes|spineshatter"] = { 5, 3, -17, 615 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 465 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 513 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 404 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 434 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 375 },
			["Clivv|spineshatter"] = { 10, 21, -104, 394 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 394 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 503 },
			["Palabola|spineshatter"] = { 17, 14, 197, 465 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 645 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 663 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 429 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 387 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 560 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 388 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 430 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 375 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 432 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 551 },
			["Skullords|spineshatter"] = { 10, 1, 134, 555 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 431 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 604 },
			["Mblol|spineshatter"] = { 4, 6, -60, 389 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 388 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 430 },
			["Delivers|spineshatter"] = { 3, 6, -35, 668 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 529 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 502 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 614 },
			["Tìes|spineshatter"] = { 5, 3, -17, 615 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 465 },
			["Brubru|spineshatter"] = { 2, 2, -22, 747 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 513 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 708 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 1225 },
		},
	},
}

