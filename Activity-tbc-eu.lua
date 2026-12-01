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
	built = 1796086765,
	builtText = "2026-11-30 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 17, 18, -53, 93 },
			["Ellilol|thunderstrike"] = { 16, 18, -61, 85 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 92 },
			["Сократ|anniversary"] = { 13, 10, -6, 62 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 166 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 82 },
			["Corness|thunderstrike"] = { 11, 7, 21, 81 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 79 },
			["Izabelyrg|spineshatter"] = { 6, 10, -21, 163 },
			["Zên|spineshatter"] = { 9, 7, 42, 93 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 82 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 70 },
			["Zanven|spineshatter"] = { 8, 4, 21, 70 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 105 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 105 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 85 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 93 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 92 },
			["Сократ|anniversary"] = { 13, 10, -6, 62 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 166 },
			["Izabelyrg|spineshatter"] = { 8, 11, -5, 163 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 82 },
			["Corness|thunderstrike"] = { 11, 7, 21, 81 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 79 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 285 },
			["Zên|spineshatter"] = { 9, 7, 42, 93 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 82 },
			["Clivv|spineshatter"] = { 10, 2, 75, 351 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 285 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 70 },
			["Zanven|spineshatter"] = { 8, 4, 21, 70 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 105 },
			["Forksache|spineshatter"] = { 7, 4, 15, 239 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 105 },
			["Nennx|spineshatter"] = { 7, 4, 47, 240 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 105 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 281 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 282 },
			["Votrex|spineshatter"] = { 7, 3, 32, 215 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 285 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 285 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 285 },
			["Mblol|spineshatter"] = { 6, 0, 79, 285 },
			["Doko|spineshatter"] = { 0, 1, -15, 278 },
			["Walida|spineshatter"] = { 0, 1, -15, 278 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 85 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 93 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 163 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 92 },
			["Сократ|anniversary"] = { 13, 10, -6, 62 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 166 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 82 },
			["Corness|thunderstrike"] = { 11, 7, 21, 81 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 79 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 285 },
			["Zên|spineshatter"] = { 9, 7, 42, 93 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 82 },
			["Clivv|spineshatter"] = { 10, 2, 75, 351 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 285 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 70 },
			["Zanven|spineshatter"] = { 8, 4, 21, 70 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 105 },
			["Forksache|spineshatter"] = { 7, 4, 15, 239 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 105 },
			["Nennx|spineshatter"] = { 7, 4, 47, 240 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 105 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 281 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 282 },
			["Votrex|spineshatter"] = { 7, 3, 32, 215 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 285 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 285 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 285 },
			["Mblol|spineshatter"] = { 6, 0, 79, 285 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 397 },
			["Doko|spineshatter"] = { 0, 1, -15, 278 },
			["Walida|spineshatter"] = { 0, 1, -15, 278 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 85 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 93 },
			["Mfkaxx|spineshatter"] = { 23, 8, 157, 105 },
			["Daisyqt|spineshatter"] = { 15, 13, 50, 285 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 163 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 92 },
			["Сократ|anniversary"] = { 13, 10, -6, 62 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 166 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 82 },
			["Corness|thunderstrike"] = { 11, 7, 21, 81 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 79 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 285 },
			["Zên|spineshatter"] = { 9, 7, 42, 93 },
			["Crúyff|spineshatter"] = { 10, 3, 66, 105 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 82 },
			["Clivv|spineshatter"] = { 10, 2, 75, 351 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 70 },
			["Zanven|spineshatter"] = { 8, 4, 21, 70 },
			["Forksache|spineshatter"] = { 7, 4, 15, 239 },
			["Nennx|spineshatter"] = { 7, 4, 47, 240 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 105 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 281 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 282 },
			["Votrex|spineshatter"] = { 7, 3, 32, 215 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 285 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 285 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 285 },
			["Mblol|spineshatter"] = { 6, 0, 79, 285 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 397 },
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 1365 },
			["Doko|spineshatter"] = { 0, 1, -15, 278 },
			["Walida|spineshatter"] = { 0, 1, -15, 278 },
		},
	},
}

