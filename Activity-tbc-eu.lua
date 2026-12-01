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
	built = 1796119158,
	builtText = "2026-12-01 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 17, 18, -53, 633 },
			["Ellilol|thunderstrike"] = { 16, 18, -61, 625 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 632 },
			["Сократ|anniversary"] = { 13, 10, -6, 602 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 706 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 622 },
			["Corness|thunderstrike"] = { 11, 7, 21, 621 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 619 },
			["Izabelyrg|spineshatter"] = { 6, 10, -21, 702 },
			["Zên|spineshatter"] = { 9, 7, 42, 633 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 621 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 610 },
			["Zanven|spineshatter"] = { 8, 4, 21, 610 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 645 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 645 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 645 },
			["Brubru|spineshatter"] = { 7, 3, 5, 513 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 625 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 633 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 702 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 632 },
			["Сократ|anniversary"] = { 13, 10, -6, 602 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 706 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 622 },
			["Corness|thunderstrike"] = { 11, 7, 21, 621 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 619 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 825 },
			["Zên|spineshatter"] = { 9, 7, 42, 633 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 621 },
			["Clivv|spineshatter"] = { 10, 2, 75, 891 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 825 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 610 },
			["Zanven|spineshatter"] = { 8, 4, 21, 610 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 645 },
			["Forksache|spineshatter"] = { 7, 4, 15, 779 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 645 },
			["Nennx|spineshatter"] = { 7, 4, 47, 780 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 645 },
			["Brubru|spineshatter"] = { 7, 3, 5, 513 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 821 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 465 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 822 },
			["Votrex|spineshatter"] = { 7, 3, 32, 755 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 825 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 825 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 825 },
			["Mblol|spineshatter"] = { 6, 0, 79, 825 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 937 },
			["Doko|spineshatter"] = { 0, 1, -15, 818 },
			["Walida|spineshatter"] = { 0, 1, -15, 818 },
		},
	},
}

