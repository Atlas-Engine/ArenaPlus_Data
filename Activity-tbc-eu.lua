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
	built = 1796093964,
	builtText = "2026-11-30 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lorsh|spineshatter"] = { 7, 3, -31, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 7, 3, 5, 93 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 17, 18, -53, 213 },
			["Ellilol|thunderstrike"] = { 16, 18, -61, 205 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 212 },
			["Сократ|anniversary"] = { 13, 10, -6, 182 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 286 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 202 },
			["Corness|thunderstrike"] = { 11, 7, 21, 201 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 199 },
			["Izabelyrg|spineshatter"] = { 6, 10, -21, 283 },
			["Zên|spineshatter"] = { 9, 7, 42, 213 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 202 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 190 },
			["Zanven|spineshatter"] = { 8, 4, 21, 190 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 225 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 225 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 225 },
			["Brubru|spineshatter"] = { 7, 3, 5, 93 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 45 },
			["Votrex|spineshatter"] = { 7, 3, 32, 335 },
			["Forksache|spineshatter"] = { 5, 4, -2, 359 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 205 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 213 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 283 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 212 },
			["Сократ|anniversary"] = { 13, 10, -6, 182 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 286 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 202 },
			["Corness|thunderstrike"] = { 11, 7, 21, 201 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 199 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 405 },
			["Zên|spineshatter"] = { 9, 7, 42, 213 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 202 },
			["Clivv|spineshatter"] = { 10, 2, 75, 471 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 405 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 190 },
			["Zanven|spineshatter"] = { 8, 4, 21, 190 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 225 },
			["Forksache|spineshatter"] = { 7, 4, 15, 359 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 225 },
			["Nennx|spineshatter"] = { 7, 4, 47, 360 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 225 },
			["Brubru|spineshatter"] = { 7, 3, 5, 93 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 401 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 45 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 402 },
			["Votrex|spineshatter"] = { 7, 3, 32, 335 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 405 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 405 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 405 },
			["Mblol|spineshatter"] = { 6, 0, 79, 405 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 517 },
			["Doko|spineshatter"] = { 0, 1, -15, 398 },
			["Walida|spineshatter"] = { 0, 1, -15, 398 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 205 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 213 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 283 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 212 },
			["Сократ|anniversary"] = { 13, 10, -6, 182 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 286 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 202 },
			["Corness|thunderstrike"] = { 11, 7, 21, 201 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 199 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 405 },
			["Zên|spineshatter"] = { 9, 7, 42, 213 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 202 },
			["Clivv|spineshatter"] = { 10, 2, 75, 471 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 405 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 190 },
			["Zanven|spineshatter"] = { 8, 4, 21, 190 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 225 },
			["Forksache|spineshatter"] = { 7, 4, 15, 359 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 225 },
			["Nennx|spineshatter"] = { 7, 4, 47, 360 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 225 },
			["Brubru|spineshatter"] = { 7, 3, 5, 93 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 401 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 45 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 402 },
			["Votrex|spineshatter"] = { 7, 3, 32, 335 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 405 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 405 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 405 },
			["Mblol|spineshatter"] = { 6, 0, 79, 405 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 517 },
			["Doko|spineshatter"] = { 0, 1, -15, 398 },
			["Walida|spineshatter"] = { 0, 1, -15, 398 },
		},
	},
}

