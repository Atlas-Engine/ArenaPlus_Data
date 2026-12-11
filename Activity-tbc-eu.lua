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
	built = 1796975956,
	builtText = "2026-12-11 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 22, 21, -40, 464 },
			["Kugellblitz|spineshatter"] = { 18, 20, -44, 494 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 435 },
			["Clivv|spineshatter"] = { 10, 21, -104, 454 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 454 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 563 },
			["Palabola|spineshatter"] = { 17, 14, 197, 525 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 705 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 489 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 447 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 620 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 448 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 490 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 435 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 492 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 611 },
			["Skullords|spineshatter"] = { 10, 1, 134, 615 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 491 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 664 },
			["Mblol|spineshatter"] = { 4, 6, -60, 449 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 448 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 490 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 589 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 562 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 674 },
			["Tìes|spineshatter"] = { 5, 3, -17, 675 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 525 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 573 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 464 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 494 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 435 },
			["Clivv|spineshatter"] = { 10, 21, -104, 454 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 454 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 563 },
			["Palabola|spineshatter"] = { 17, 14, 197, 525 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 705 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 723 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 489 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 447 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 620 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 448 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 490 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 435 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 492 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 611 },
			["Skullords|spineshatter"] = { 10, 1, 134, 615 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 491 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 664 },
			["Mblol|spineshatter"] = { 4, 6, -60, 449 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 448 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 490 },
			["Delivers|spineshatter"] = { 3, 6, -35, 728 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 589 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 562 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 674 },
			["Tìes|spineshatter"] = { 5, 3, -17, 675 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 525 },
			["Brubru|spineshatter"] = { 2, 2, -22, 807 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 573 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 768 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 1285 },
		},
	},
}

