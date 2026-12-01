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
	built = 1796104767,
	builtText = "2026-12-01 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 7, 3, 5, 273 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 385 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 393 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 463 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 392 },
			["Сократ|anniversary"] = { 13, 10, -6, 362 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 466 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 382 },
			["Corness|thunderstrike"] = { 11, 7, 21, 381 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 379 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 585 },
			["Zên|spineshatter"] = { 9, 7, 42, 393 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 382 },
			["Clivv|spineshatter"] = { 10, 2, 75, 651 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 585 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 370 },
			["Zanven|spineshatter"] = { 8, 4, 21, 370 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 405 },
			["Forksache|spineshatter"] = { 7, 4, 15, 539 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 405 },
			["Nennx|spineshatter"] = { 7, 4, 47, 540 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 405 },
			["Brubru|spineshatter"] = { 7, 3, 5, 273 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 581 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 225 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 582 },
			["Votrex|spineshatter"] = { 7, 3, 32, 515 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 585 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 585 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 585 },
			["Mblol|spineshatter"] = { 6, 0, 79, 585 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 697 },
			["Doko|spineshatter"] = { 0, 1, -15, 578 },
			["Walida|spineshatter"] = { 0, 1, -15, 578 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 385 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 393 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 463 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 392 },
			["Сократ|anniversary"] = { 13, 10, -6, 362 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 466 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 382 },
			["Corness|thunderstrike"] = { 11, 7, 21, 381 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 379 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 585 },
			["Zên|spineshatter"] = { 9, 7, 42, 393 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 382 },
			["Clivv|spineshatter"] = { 10, 2, 75, 651 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 585 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 370 },
			["Zanven|spineshatter"] = { 8, 4, 21, 370 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 405 },
			["Forksache|spineshatter"] = { 7, 4, 15, 539 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 405 },
			["Nennx|spineshatter"] = { 7, 4, 47, 540 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 405 },
			["Brubru|spineshatter"] = { 7, 3, 5, 273 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 581 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 225 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 582 },
			["Votrex|spineshatter"] = { 7, 3, 32, 515 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 585 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 585 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 585 },
			["Mblol|spineshatter"] = { 6, 0, 79, 585 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 697 },
			["Doko|spineshatter"] = { 0, 1, -15, 578 },
			["Walida|spineshatter"] = { 0, 1, -15, 578 },
		},
	},
}

