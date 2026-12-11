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
	built = 1796983159,
	builtText = "2026-12-11 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 584 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 614 },
			["Clivv|spineshatter"] = { 10, 21, -104, 574 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 574 },
			["Palabola|spineshatter"] = { 17, 14, 197, 645 },
			["Lôlgroundit|spineshatter"] = { 14, 11, 53, 683 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 567 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 568 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 610 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 556 },
			["Izabelyrg|spineshatter"] = { 11, 5, 53, 555 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 612 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 611 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 609 },
			["Mblol|spineshatter"] = { 4, 6, -60, 569 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 568 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 610 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 683 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 645 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 693 },
			["Nutcracky|spineshatter"] = { 4, 0, 47, 709 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 584 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 614 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 555 },
			["Clivv|spineshatter"] = { 10, 21, -104, 574 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 574 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 683 },
			["Palabola|spineshatter"] = { 17, 14, 197, 645 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 825 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 843 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 609 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 567 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 740 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 568 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 610 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 556 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 612 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 731 },
			["Skullords|spineshatter"] = { 10, 1, 134, 735 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 611 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 784 },
			["Mblol|spineshatter"] = { 4, 6, -60, 569 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 568 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 610 },
			["Delivers|spineshatter"] = { 3, 6, -35, 848 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 709 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 683 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 794 },
			["Tìes|spineshatter"] = { 5, 3, -17, 795 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 645 },
			["Brubru|spineshatter"] = { 2, 2, -22, 927 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 693 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 888 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 1405 },
		},
	},
}

