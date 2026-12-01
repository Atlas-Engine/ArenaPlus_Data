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
	built = 1796137156,
	builtText = "2026-12-01 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Djznx|thunderstrike"] = { 3, 0, 9, 45 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Djznx|thunderstrike"] = { 3, 0, 9, 45 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Djznx|thunderstrike"] = { 3, 0, 9, 45 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Djznx|thunderstrike"] = { 3, 0, 9, 45 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 925 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 933 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 1002 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 932 },
			["Сократ|anniversary"] = { 13, 10, -6, 902 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 1006 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 921 },
			["Corness|thunderstrike"] = { 11, 7, 21, 921 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 919 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 1125 },
			["Zên|spineshatter"] = { 9, 7, 42, 933 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 921 },
			["Clivv|spineshatter"] = { 10, 2, 75, 1191 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 1125 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 910 },
			["Zanven|spineshatter"] = { 8, 4, 21, 910 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 945 },
			["Forksache|spineshatter"] = { 7, 4, 15, 1079 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 945 },
			["Nennx|spineshatter"] = { 7, 4, 47, 1080 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 945 },
			["Brubru|spineshatter"] = { 7, 3, 5, 813 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 1121 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 765 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 1122 },
			["Votrex|spineshatter"] = { 7, 3, 32, 1055 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 1125 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 1125 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 1125 },
			["Mblol|spineshatter"] = { 6, 0, 79, 1125 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 1237 },
			["Djznx|thunderstrike"] = { 3, 0, 9, 45 },
			["Maraani|thunderstrike"] = { 3, 0, 9, 45 },
			["Doko|spineshatter"] = { 0, 1, -15, 1118 },
			["Walida|spineshatter"] = { 0, 1, -15, 1118 },
		},
	},
}

