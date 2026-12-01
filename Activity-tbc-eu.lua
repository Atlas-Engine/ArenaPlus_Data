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
	built = 1796115559,
	builtText = "2026-12-01 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 17, 18, -53, 573 },
			["Ellilol|thunderstrike"] = { 16, 18, -61, 565 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 572 },
			["Сократ|anniversary"] = { 13, 10, -6, 542 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 646 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 562 },
			["Corness|thunderstrike"] = { 11, 7, 21, 561 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 559 },
			["Izabelyrg|spineshatter"] = { 6, 10, -21, 643 },
			["Zên|spineshatter"] = { 9, 7, 42, 573 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 562 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 550 },
			["Zanven|spineshatter"] = { 8, 4, 21, 550 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 585 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 585 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 585 },
			["Brubru|spineshatter"] = { 7, 3, 5, 453 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 405 },
			["Votrex|spineshatter"] = { 7, 3, 32, 695 },
			["Forksache|spineshatter"] = { 5, 4, -2, 719 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 565 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 573 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 643 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 572 },
			["Сократ|anniversary"] = { 13, 10, -6, 542 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 646 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 562 },
			["Corness|thunderstrike"] = { 11, 7, 21, 561 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 559 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 765 },
			["Zên|spineshatter"] = { 9, 7, 42, 573 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 562 },
			["Clivv|spineshatter"] = { 10, 2, 75, 831 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 765 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 550 },
			["Zanven|spineshatter"] = { 8, 4, 21, 550 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 585 },
			["Forksache|spineshatter"] = { 7, 4, 15, 719 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 585 },
			["Nennx|spineshatter"] = { 7, 4, 47, 720 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 585 },
			["Brubru|spineshatter"] = { 7, 3, 5, 453 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 761 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 405 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 762 },
			["Votrex|spineshatter"] = { 7, 3, 32, 695 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 765 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 765 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 765 },
			["Mblol|spineshatter"] = { 6, 0, 79, 765 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 877 },
			["Doko|spineshatter"] = { 0, 1, -15, 758 },
			["Walida|spineshatter"] = { 0, 1, -15, 758 },
		},
	},
}

