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
	built = 1796101165,
	builtText = "2026-11-30 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lorsh|spineshatter"] = { 7, 3, -31, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 17, 18, -53, 333 },
			["Ellilol|thunderstrike"] = { 16, 18, -61, 325 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 332 },
			["Сократ|anniversary"] = { 13, 10, -6, 302 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 322 },
			["Corness|thunderstrike"] = { 11, 7, 21, 321 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 319 },
			["Zên|spineshatter"] = { 9, 7, 42, 333 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 322 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 310 },
			["Zanven|spineshatter"] = { 8, 4, 21, 310 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 345 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 345 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 345 },
			["Brubru|spineshatter"] = { 7, 3, 5, 213 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 325 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 333 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 403 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 332 },
			["Сократ|anniversary"] = { 13, 10, -6, 302 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 406 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 322 },
			["Corness|thunderstrike"] = { 11, 7, 21, 321 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 319 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 525 },
			["Zên|spineshatter"] = { 9, 7, 42, 333 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 322 },
			["Clivv|spineshatter"] = { 10, 2, 75, 591 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 525 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 310 },
			["Zanven|spineshatter"] = { 8, 4, 21, 310 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 345 },
			["Forksache|spineshatter"] = { 7, 4, 15, 479 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 345 },
			["Nennx|spineshatter"] = { 7, 4, 47, 480 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 345 },
			["Brubru|spineshatter"] = { 7, 3, 5, 213 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 521 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 165 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 522 },
			["Votrex|spineshatter"] = { 7, 3, 32, 455 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 525 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 525 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 525 },
			["Mblol|spineshatter"] = { 6, 0, 79, 525 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 637 },
			["Doko|spineshatter"] = { 0, 1, -15, 518 },
			["Walida|spineshatter"] = { 0, 1, -15, 518 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 325 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 333 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 403 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 332 },
			["Сократ|anniversary"] = { 13, 10, -6, 302 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 406 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 322 },
			["Corness|thunderstrike"] = { 11, 7, 21, 321 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 319 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 525 },
			["Zên|spineshatter"] = { 9, 7, 42, 333 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 322 },
			["Clivv|spineshatter"] = { 10, 2, 75, 591 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 525 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 310 },
			["Zanven|spineshatter"] = { 8, 4, 21, 310 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 345 },
			["Forksache|spineshatter"] = { 7, 4, 15, 479 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 345 },
			["Nennx|spineshatter"] = { 7, 4, 47, 480 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 345 },
			["Brubru|spineshatter"] = { 7, 3, 5, 213 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 521 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 165 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 522 },
			["Votrex|spineshatter"] = { 7, 3, 32, 455 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 525 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 525 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 525 },
			["Mblol|spineshatter"] = { 6, 0, 79, 525 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 637 },
			["Doko|spineshatter"] = { 0, 1, -15, 518 },
			["Walida|spineshatter"] = { 0, 1, -15, 518 },
		},
	},
}

