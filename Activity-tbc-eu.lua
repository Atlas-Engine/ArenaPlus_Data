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
	built = 1796111962,
	builtText = "2026-12-01 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Lorsh|spineshatter"] = { 7, 3, -31, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 513 },
			["Ellilol|thunderstrike"] = { 22, 19, -9, 505 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 512 },
			["Сократ|anniversary"] = { 13, 10, -6, 482 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 586 },
			["Izabelyrg|spineshatter"] = { 8, 11, -5, 583 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 502 },
			["Corness|thunderstrike"] = { 11, 7, 21, 501 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 499 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 705 },
			["Zên|spineshatter"] = { 9, 7, 42, 513 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 502 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 705 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 490 },
			["Zanven|spineshatter"] = { 8, 4, 21, 490 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 525 },
			["Forksache|spineshatter"] = { 7, 4, 15, 659 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 525 },
			["Nennx|spineshatter"] = { 7, 4, 47, 660 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 525 },
			["Brubru|spineshatter"] = { 7, 3, 5, 393 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 701 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 345 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 702 },
			["Votrex|spineshatter"] = { 7, 3, 32, 635 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 705 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 705 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 705 },
			["Mblol|spineshatter"] = { 6, 0, 79, 705 },
			["Doko|spineshatter"] = { 0, 1, -15, 698 },
			["Walida|spineshatter"] = { 0, 1, -15, 698 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 505 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 513 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 583 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 512 },
			["Сократ|anniversary"] = { 13, 10, -6, 482 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 586 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 502 },
			["Corness|thunderstrike"] = { 11, 7, 21, 501 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 499 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 705 },
			["Zên|spineshatter"] = { 9, 7, 42, 513 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 502 },
			["Clivv|spineshatter"] = { 10, 2, 75, 771 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 705 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 490 },
			["Zanven|spineshatter"] = { 8, 4, 21, 490 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 525 },
			["Forksache|spineshatter"] = { 7, 4, 15, 659 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 525 },
			["Nennx|spineshatter"] = { 7, 4, 47, 660 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 525 },
			["Brubru|spineshatter"] = { 7, 3, 5, 393 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 701 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 345 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 702 },
			["Votrex|spineshatter"] = { 7, 3, 32, 635 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 705 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 705 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 705 },
			["Mblol|spineshatter"] = { 6, 0, 79, 705 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 817 },
			["Doko|spineshatter"] = { 0, 1, -15, 698 },
			["Walida|spineshatter"] = { 0, 1, -15, 698 },
		},
	},
}

