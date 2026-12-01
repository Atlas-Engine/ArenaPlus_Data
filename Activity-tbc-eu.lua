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
	built = 1796083166,
	builtText = "2026-11-30 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 17, 18, -53, 33 },
			["Ellilol|thunderstrike"] = { 16, 18, -61, 25 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 32 },
			["Сократ|anniversary"] = { 11, 10, -23, 45 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 22 },
			["Corness|thunderstrike"] = { 11, 7, 21, 21 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 19 },
			["Zên|spineshatter"] = { 9, 7, 42, 33 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 22 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 10 },
			["Zanven|spineshatter"] = { 8, 4, 21, 10 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 45 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 45 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 17, 18, -53, 33 },
			["Ellilol|thunderstrike"] = { 16, 18, -61, 25 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 32 },
			["Сократ|anniversary"] = { 11, 10, -23, 45 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 106 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 22 },
			["Corness|thunderstrike"] = { 11, 7, 21, 21 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 19 },
			["Izabelyrg|spineshatter"] = { 6, 10, -21, 103 },
			["Zên|spineshatter"] = { 9, 7, 42, 33 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 22 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 10 },
			["Zanven|spineshatter"] = { 8, 4, 21, 10 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 45 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 45 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 45 },
			["Votrex|spineshatter"] = { 7, 3, 32, 155 },
			["Forksache|spineshatter"] = { 5, 4, -2, 179 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 25 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 33 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 103 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 32 },
			["Сократ|anniversary"] = { 11, 10, -23, 45 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 106 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 22 },
			["Corness|thunderstrike"] = { 11, 7, 21, 21 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 19 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 225 },
			["Zên|spineshatter"] = { 9, 7, 42, 33 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 22 },
			["Clivv|spineshatter"] = { 10, 2, 75, 291 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 225 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 10 },
			["Zanven|spineshatter"] = { 8, 4, 21, 10 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 45 },
			["Forksache|spineshatter"] = { 7, 4, 15, 179 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 45 },
			["Nennx|spineshatter"] = { 7, 4, 47, 180 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 45 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 221 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 222 },
			["Votrex|spineshatter"] = { 7, 3, 32, 155 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 225 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 225 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 225 },
			["Mblol|spineshatter"] = { 6, 0, 79, 225 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 337 },
			["Doko|spineshatter"] = { 0, 1, -15, 218 },
			["Walida|spineshatter"] = { 0, 1, -15, 218 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 25 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 33 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 103 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 32 },
			["Сократ|anniversary"] = { 11, 10, -23, 45 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 106 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 22 },
			["Corness|thunderstrike"] = { 11, 7, 21, 21 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 19 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 225 },
			["Zên|spineshatter"] = { 9, 7, 42, 33 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 22 },
			["Clivv|spineshatter"] = { 10, 2, 75, 291 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 225 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 10 },
			["Zanven|spineshatter"] = { 8, 4, 21, 10 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 45 },
			["Forksache|spineshatter"] = { 7, 4, 15, 179 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 45 },
			["Nennx|spineshatter"] = { 7, 4, 47, 180 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 45 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 221 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 222 },
			["Votrex|spineshatter"] = { 7, 3, 32, 155 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 225 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 225 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 225 },
			["Mblol|spineshatter"] = { 6, 0, 79, 225 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 337 },
			["Doko|spineshatter"] = { 0, 1, -15, 218 },
			["Walida|spineshatter"] = { 0, 1, -15, 218 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 25 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 33 },
			["Mfkaxx|spineshatter"] = { 23, 8, 157, 45 },
			["Crúyff|spineshatter"] = { 23, 7, 179, 45 },
			["Clivv|spineshatter"] = { 15, 13, 54, 291 },
			["Daisyqt|spineshatter"] = { 15, 13, 50, 225 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 103 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 32 },
			["Hurtie|spineshatter"] = { 12, 9, -10, 10 },
			["Zanven|spineshatter"] = { 12, 9, -17, 10 },
			["Сократ|anniversary"] = { 11, 10, -23, 45 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 106 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 22 },
			["Corness|thunderstrike"] = { 11, 7, 21, 21 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 19 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 225 },
			["Zên|spineshatter"] = { 9, 7, 42, 33 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 22 },
			["Forksache|spineshatter"] = { 7, 4, 15, 179 },
			["Moscuerta|spineshatter"] = { 7, 4, -6, 1398 },
			["Nennx|spineshatter"] = { 7, 4, 47, 180 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 45 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 221 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 222 },
			["Votrex|spineshatter"] = { 7, 3, 32, 155 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 225 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 225 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 225 },
			["Mblol|spineshatter"] = { 6, 0, 79, 225 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 337 },
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 1305 },
			["Doko|spineshatter"] = { 0, 1, -15, 218 },
			["Walida|spineshatter"] = { 0, 1, -15, 218 },
		},
	},
}

