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
	built = 1796979558,
	builtText = "2026-12-11 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 17, 20, -77, 524 },
			["Kugellblitz|spineshatter"] = { 17, 20, -59, 554 },
			["Izabelyrg|spineshatter"] = { 18, 14, -1, 495 },
			["Clivv|spineshatter"] = { 10, 21, -104, 514 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 514 },
			["Palabola|spineshatter"] = { 17, 14, 197, 585 },
			["Lôlgroundit|spineshatter"] = { 14, 11, 53, 623 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 507 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 508 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 550 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 496 },
			["Iogaila|spineshatter"] = { 7, 9, 9, 680 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 552 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 671 },
			["Skullords|spineshatter"] = { 10, 1, 134, 675 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 551 },
			["Druidcoachx|spineshatter"] = { 4, 6, -43, 549 },
			["Mblol|spineshatter"] = { 4, 6, -60, 509 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 508 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 550 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 623 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 585 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 633 },
			["Nutcracky|spineshatter"] = { 4, 0, 47, 649 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Carrÿ|spineshatter"] = { 29, 23, 8, 524 },
			["Kugellblitz|spineshatter"] = { 25, 22, 5, 554 },
			["Izabelyrg|spineshatter"] = { 19, 14, 7, 495 },
			["Clivv|spineshatter"] = { 10, 21, -104, 514 },
			["Daisyqt|spineshatter"] = { 10, 21, -104, 514 },
			["Lôlgroundit|spineshatter"] = { 17, 14, 53, 623 },
			["Palabola|spineshatter"] = { 17, 14, 197, 585 },
			["Hanmeimei|spineshatter"] = { 13, 10, -33, 765 },
			["Trongodx|spineshatter"] = { 13, 10, -25, 783 },
			["Druidcoachx|spineshatter"] = { 7, 12, -95, 549 },
			["Daddybeast|spineshatter"] = { 13, 4, 128, 507 },
			["Iogaila|spineshatter"] = { 8, 9, 22, 680 },
			["Moscuerta|spineshatter"] = { 13, 4, 45, 508 },
			["Agaj|thunderstrike"] = { 10, 6, 15, 550 },
			["Bagladybetty|spineshatter"] = { 11, 5, 111, 496 },
			["Zapahsexa|thunderstrike"] = { 10, 6, 15, 552 },
			["Druidcoachxx|spineshatter"] = { 10, 1, 49, 671 },
			["Skullords|spineshatter"] = { 10, 1, 134, 675 },
			["Alisanne|spineshatter"] = { 5, 5, 7, 551 },
			["Bezikki|spineshatter"] = { 3, 7, -44, 724 },
			["Mblol|spineshatter"] = { 4, 6, -60, 509 },
			["Notagainqt|spineshatter"] = { 4, 6, -60, 508 },
			["Sheezlong|spineshatter"] = { 5, 5, 7, 550 },
			["Delivers|spineshatter"] = { 3, 6, -35, 788 },
			["Nutcracky|spineshatter"] = { 8, 1, 88, 649 },
			["Sonickan|thunderstrike"] = { 3, 5, -12, 623 },
			["Stupidänimal|spineshatter"] = { 5, 3, -38, 734 },
			["Tìes|spineshatter"] = { 5, 3, -17, 735 },
			["Panicspank|spineshatter"] = { 2, 3, -3, 585 },
			["Brubru|spineshatter"] = { 2, 2, -22, 867 },
			["Mfkaxx|spineshatter"] = { 4, 0, 35, 633 },
			["Itsrng|spineshatter"] = { 0, 3, -32, 828 },
			["Schurkelade|spineshatter"] = { 1, 1, -19, 1345 },
		},
	},
}

