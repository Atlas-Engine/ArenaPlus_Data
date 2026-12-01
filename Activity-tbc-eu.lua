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
	built = 1796133558,
	builtText = "2026-12-01 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Lorsh|spineshatter"] = { 7, 3, -31, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 865 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 873 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 942 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 872 },
			["Сократ|anniversary"] = { 13, 10, -6, 842 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 946 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 862 },
			["Corness|thunderstrike"] = { 11, 7, 21, 861 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 859 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 1065 },
			["Zên|spineshatter"] = { 9, 7, 42, 873 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 861 },
			["Clivv|spineshatter"] = { 10, 2, 75, 1131 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 1065 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 850 },
			["Zanven|spineshatter"] = { 8, 4, 21, 850 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 885 },
			["Forksache|spineshatter"] = { 7, 4, 15, 1019 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 885 },
			["Nennx|spineshatter"] = { 7, 4, 47, 1020 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 885 },
			["Brubru|spineshatter"] = { 7, 3, 5, 753 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 1061 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 705 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 1062 },
			["Votrex|spineshatter"] = { 7, 3, 32, 995 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 1065 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 1065 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 1065 },
			["Mblol|spineshatter"] = { 6, 0, 79, 1065 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 1177 },
			["Doko|spineshatter"] = { 0, 1, -15, 1058 },
			["Walida|spineshatter"] = { 0, 1, -15, 1058 },
		},
	},
}

