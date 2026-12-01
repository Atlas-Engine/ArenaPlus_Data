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
	built = 1796129958,
	builtText = "2026-12-01 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 7, 3, 5, 693 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 805 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 813 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 882 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 812 },
			["Сократ|anniversary"] = { 13, 10, -6, 782 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 886 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 802 },
			["Corness|thunderstrike"] = { 11, 7, 21, 801 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 799 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 1005 },
			["Zên|spineshatter"] = { 9, 7, 42, 813 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 801 },
			["Clivv|spineshatter"] = { 10, 2, 75, 1071 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 1005 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 790 },
			["Zanven|spineshatter"] = { 8, 4, 21, 790 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 825 },
			["Forksache|spineshatter"] = { 7, 4, 15, 959 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 825 },
			["Nennx|spineshatter"] = { 7, 4, 47, 960 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 825 },
			["Brubru|spineshatter"] = { 7, 3, 5, 693 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 1001 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 645 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 1002 },
			["Votrex|spineshatter"] = { 7, 3, 32, 935 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 1005 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 1005 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 1005 },
			["Mblol|spineshatter"] = { 6, 0, 79, 1005 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 1117 },
			["Doko|spineshatter"] = { 0, 1, -15, 998 },
			["Walida|spineshatter"] = { 0, 1, -15, 998 },
		},
	},
}

