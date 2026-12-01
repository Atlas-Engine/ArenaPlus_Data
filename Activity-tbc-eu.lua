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
	built = 1796090366,
	builtText = "2026-11-30 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 7, 3, 5, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 17, 18, -53, 153 },
			["Ellilol|thunderstrike"] = { 16, 18, -61, 145 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 152 },
			["Сократ|anniversary"] = { 13, 10, -6, 122 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 142 },
			["Corness|thunderstrike"] = { 11, 7, 21, 141 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 139 },
			["Zên|spineshatter"] = { 9, 7, 42, 153 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 142 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 130 },
			["Zanven|spineshatter"] = { 8, 4, 21, 130 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 165 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 165 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 165 },
			["Brubru|spineshatter"] = { 7, 3, 5, 33 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 153 },
			["Ellilol|thunderstrike"] = { 22, 19, -9, 145 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 152 },
			["Сократ|anniversary"] = { 13, 10, -6, 122 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 226 },
			["Izabelyrg|spineshatter"] = { 8, 11, -5, 223 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 142 },
			["Corness|thunderstrike"] = { 11, 7, 21, 141 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 139 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 345 },
			["Zên|spineshatter"] = { 9, 7, 42, 153 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 142 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 345 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 130 },
			["Zanven|spineshatter"] = { 8, 4, 21, 130 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 165 },
			["Forksache|spineshatter"] = { 7, 4, 15, 299 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 165 },
			["Nennx|spineshatter"] = { 7, 4, 47, 300 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 165 },
			["Brubru|spineshatter"] = { 7, 3, 5, 33 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 341 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 342 },
			["Votrex|spineshatter"] = { 7, 3, 32, 275 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 345 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 345 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 345 },
			["Mblol|spineshatter"] = { 6, 0, 79, 345 },
			["Doko|spineshatter"] = { 0, 1, -15, 338 },
			["Walida|spineshatter"] = { 0, 1, -15, 338 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 145 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 153 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 223 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 152 },
			["Сократ|anniversary"] = { 13, 10, -6, 122 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 226 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 142 },
			["Corness|thunderstrike"] = { 11, 7, 21, 141 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 139 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 345 },
			["Zên|spineshatter"] = { 9, 7, 42, 153 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 142 },
			["Clivv|spineshatter"] = { 10, 2, 75, 411 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 345 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 130 },
			["Zanven|spineshatter"] = { 8, 4, 21, 130 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 165 },
			["Forksache|spineshatter"] = { 7, 4, 15, 299 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 165 },
			["Nennx|spineshatter"] = { 7, 4, 47, 300 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 165 },
			["Brubru|spineshatter"] = { 7, 3, 5, 33 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 341 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 342 },
			["Votrex|spineshatter"] = { 7, 3, 32, 275 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 345 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 345 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 345 },
			["Mblol|spineshatter"] = { 6, 0, 79, 345 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 457 },
			["Doko|spineshatter"] = { 0, 1, -15, 338 },
			["Walida|spineshatter"] = { 0, 1, -15, 338 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 145 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 153 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 223 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 152 },
			["Сократ|anniversary"] = { 13, 10, -6, 122 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 226 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 142 },
			["Corness|thunderstrike"] = { 11, 7, 21, 141 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 139 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 345 },
			["Zên|spineshatter"] = { 9, 7, 42, 153 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 142 },
			["Clivv|spineshatter"] = { 10, 2, 75, 411 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 345 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 130 },
			["Zanven|spineshatter"] = { 8, 4, 21, 130 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 165 },
			["Forksache|spineshatter"] = { 7, 4, 15, 299 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 165 },
			["Nennx|spineshatter"] = { 7, 4, 47, 300 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 165 },
			["Brubru|spineshatter"] = { 7, 3, 5, 33 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 341 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 342 },
			["Votrex|spineshatter"] = { 7, 3, 32, 275 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 345 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 345 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 345 },
			["Mblol|spineshatter"] = { 6, 0, 79, 345 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 457 },
			["Sákuråßurst|spineshatter"] = { 1, 1, -13, 1425 },
			["Doko|spineshatter"] = { 0, 1, -15, 338 },
			["Walida|spineshatter"] = { 0, 1, -15, 338 },
		},
	},
}

