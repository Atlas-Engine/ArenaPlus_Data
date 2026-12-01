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
	built = 1796140765,
	builtText = "2026-12-01 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 2, 2, -14, 22 },
			["Lorsh|spineshatter"] = { 2, 2, -27, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 2, 2, -14, 22 },
			["Lorsh|spineshatter"] = { 2, 2, -27, 22 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 105 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 2, 2, -14, 22 },
			["Lorsh|spineshatter"] = { 2, 2, -27, 22 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 105 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 2, 2, -14, 22 },
			["Lorsh|spineshatter"] = { 2, 2, -27, 22 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 105 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 985 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 993 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 1063 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 992 },
			["Сократ|anniversary"] = { 13, 10, -6, 962 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 1066 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 982 },
			["Corness|thunderstrike"] = { 11, 7, 21, 981 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 979 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 1185 },
			["Zên|spineshatter"] = { 9, 7, 42, 993 },
			["Brubru|spineshatter"] = { 9, 5, -9, 22 },
			["Lorsh|spineshatter"] = { 9, 5, -58, 22 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 982 },
			["Clivv|spineshatter"] = { 10, 2, 75, 1251 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 1185 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 970 },
			["Zanven|spineshatter"] = { 8, 4, 21, 970 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 1005 },
			["Forksache|spineshatter"] = { 7, 4, 15, 1139 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 1005 },
			["Nennx|spineshatter"] = { 7, 4, 47, 1140 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 1005 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 1181 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 1182 },
			["Votrex|spineshatter"] = { 7, 3, 32, 1115 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 1185 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 1185 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 1185 },
			["Mblol|spineshatter"] = { 6, 0, 79, 1185 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 1297 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 105 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 105 },
			["Doko|spineshatter"] = { 0, 1, -15, 1178 },
			["Walida|spineshatter"] = { 0, 1, -15, 1178 },
		},
	},
}

