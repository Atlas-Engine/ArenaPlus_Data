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
	built = 1796108368,
	builtText = "2026-12-01 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 7, 3, 5, 334 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 445 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 453 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 452 },
			["Сократ|anniversary"] = { 13, 10, -6, 422 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 526 },
			["Izabelyrg|spineshatter"] = { 8, 11, -5, 523 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 442 },
			["Corness|thunderstrike"] = { 11, 7, 21, 441 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 439 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 645 },
			["Zên|spineshatter"] = { 9, 7, 42, 453 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 442 },
			["Clivv|spineshatter"] = { 10, 2, 75, 711 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 645 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 430 },
			["Zanven|spineshatter"] = { 8, 4, 21, 430 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 465 },
			["Forksache|spineshatter"] = { 7, 4, 15, 599 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 465 },
			["Nennx|spineshatter"] = { 7, 4, 47, 600 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 465 },
			["Brubru|spineshatter"] = { 7, 3, 5, 334 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 641 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 285 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 642 },
			["Votrex|spineshatter"] = { 7, 3, 32, 575 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 645 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 645 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 645 },
			["Mblol|spineshatter"] = { 6, 0, 79, 645 },
			["Doko|spineshatter"] = { 0, 1, -15, 638 },
			["Walida|spineshatter"] = { 0, 1, -15, 638 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 445 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 453 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 523 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 452 },
			["Сократ|anniversary"] = { 13, 10, -6, 422 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 526 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 442 },
			["Corness|thunderstrike"] = { 11, 7, 21, 441 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 439 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 645 },
			["Zên|spineshatter"] = { 9, 7, 42, 453 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 442 },
			["Clivv|spineshatter"] = { 10, 2, 75, 711 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 645 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 430 },
			["Zanven|spineshatter"] = { 8, 4, 21, 430 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 465 },
			["Forksache|spineshatter"] = { 7, 4, 15, 599 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 465 },
			["Nennx|spineshatter"] = { 7, 4, 47, 600 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 465 },
			["Brubru|spineshatter"] = { 7, 3, 5, 334 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 641 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 285 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 642 },
			["Votrex|spineshatter"] = { 7, 3, 32, 575 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 645 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 645 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 645 },
			["Mblol|spineshatter"] = { 6, 0, 79, 645 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 757 },
			["Doko|spineshatter"] = { 0, 1, -15, 638 },
			["Walida|spineshatter"] = { 0, 1, -15, 638 },
		},
	},
}

