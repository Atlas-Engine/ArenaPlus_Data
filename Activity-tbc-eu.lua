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
	built = 1796144361,
	builtText = "2026-12-01 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 25 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 25 },
			["Brubru|spineshatter"] = { 2, 2, -14, 82 },
			["Lorsh|spineshatter"] = { 2, 2, -27, 82 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 165 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 25 },
			["Brubru|spineshatter"] = { 2, 2, -14, 82 },
			["Lorsh|spineshatter"] = { 2, 2, -27, 82 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 165 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 25 },
			["Brubru|spineshatter"] = { 2, 2, -14, 82 },
			["Lorsh|spineshatter"] = { 2, 2, -27, 82 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 165 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 1045 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 1053 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 1123 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 1052 },
			["Сократ|anniversary"] = { 13, 10, -6, 1022 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 1126 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 1042 },
			["Corness|thunderstrike"] = { 11, 7, 21, 1041 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 1039 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 1245 },
			["Zên|spineshatter"] = { 9, 7, 42, 1053 },
			["Brubru|spineshatter"] = { 9, 5, -9, 82 },
			["Lorsh|spineshatter"] = { 9, 5, -58, 82 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 1042 },
			["Clivv|spineshatter"] = { 10, 2, 75, 1311 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 1245 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 1030 },
			["Zanven|spineshatter"] = { 8, 4, 21, 1030 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 1065 },
			["Forksache|spineshatter"] = { 7, 4, 15, 1199 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 1065 },
			["Nennx|spineshatter"] = { 7, 4, 47, 1200 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 1065 },
			["Bernadotte|thunderstrike"] = { 5, 5, 9, 25 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 1241 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 1242 },
			["Votrex|spineshatter"] = { 7, 3, 32, 1175 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 1245 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 1245 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 1245 },
			["Mblol|spineshatter"] = { 6, 0, 79, 1245 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 1357 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 165 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 165 },
			["Doko|spineshatter"] = { 0, 1, -15, 1238 },
			["Walida|spineshatter"] = { 0, 1, -15, 1238 },
		},
	},
}

