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
	built = 1796097564,
	builtText = "2026-11-30 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 7, 3, 5, 153 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Shadøwsfall|thunderstrike"] = { 17, 18, -53, 273 },
			["Ellilol|thunderstrike"] = { 16, 18, -61, 265 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 272 },
			["Сократ|anniversary"] = { 13, 10, -6, 242 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 346 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 262 },
			["Corness|thunderstrike"] = { 11, 7, 21, 261 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 259 },
			["Izabelyrg|spineshatter"] = { 6, 10, -21, 343 },
			["Zên|spineshatter"] = { 9, 7, 42, 273 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 262 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 250 },
			["Zanven|spineshatter"] = { 8, 4, 21, 250 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 285 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 285 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 285 },
			["Brubru|spineshatter"] = { 7, 3, 5, 153 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 265 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 273 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 343 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 272 },
			["Сократ|anniversary"] = { 13, 10, -6, 242 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 346 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 262 },
			["Corness|thunderstrike"] = { 11, 7, 21, 261 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 259 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 465 },
			["Zên|spineshatter"] = { 9, 7, 42, 273 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 262 },
			["Clivv|spineshatter"] = { 10, 2, 75, 531 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 465 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 250 },
			["Zanven|spineshatter"] = { 8, 4, 21, 250 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 285 },
			["Forksache|spineshatter"] = { 7, 4, 15, 419 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 285 },
			["Nennx|spineshatter"] = { 7, 4, 47, 420 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 285 },
			["Brubru|spineshatter"] = { 7, 3, 5, 153 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 461 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 105 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 462 },
			["Votrex|spineshatter"] = { 7, 3, 32, 395 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 465 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 465 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 465 },
			["Mblol|spineshatter"] = { 6, 0, 79, 465 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 577 },
			["Doko|spineshatter"] = { 0, 1, -15, 458 },
			["Walida|spineshatter"] = { 0, 1, -15, 458 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 29, 23, 1, 265 },
			["Shadøwsfall|thunderstrike"] = { 29, 23, 1, 273 },
			["Izabelyrg|spineshatter"] = { 10, 16, -64, 343 },
			["Пиноккио|anniversary"] = { 13, 10, -6, 272 },
			["Сократ|anniversary"] = { 13, 10, -6, 242 },
			["Hadzi|spineshatter"] = { 8, 11, 39, 346 },
			["Abrødolph|spineshatter"] = { 10, 8, 47, 262 },
			["Corness|thunderstrike"] = { 11, 7, 21, 261 },
			["Grimroll|thunderstrike"] = { 11, 7, 21, 259 },
			["Xiaohong|spineshatter"] = { 10, 6, -11, 465 },
			["Zên|spineshatter"] = { 9, 7, 42, 273 },
			["Bagladybetty|spineshatter"] = { 5, 7, -36, 262 },
			["Clivv|spineshatter"] = { 10, 2, 75, 531 },
			["Daisyqt|spineshatter"] = { 10, 2, 75, 465 },
			["Hurtie|spineshatter"] = { 8, 4, 23, 250 },
			["Zanven|spineshatter"] = { 8, 4, 21, 250 },
			["Crúyff|spineshatter"] = { 8, 3, 61, 285 },
			["Forksache|spineshatter"] = { 7, 4, 15, 419 },
			["Mfkaxx|spineshatter"] = { 8, 3, 63, 285 },
			["Nennx|spineshatter"] = { 7, 4, 47, 420 },
			["Ãäøàáåø|spineshatter"] = { 7, 3, 31, 285 },
			["Brubru|spineshatter"] = { 7, 3, 5, 153 },
			["Ctrlaltdad|thunderstrike"] = { 3, 7, -55, 461 },
			["Lorsh|spineshatter"] = { 7, 3, -31, 105 },
			["Ungnevird|thunderstrike"] = { 3, 7, -75, 462 },
			["Votrex|spineshatter"] = { 7, 3, 32, 395 },
			["Thadoraa|spineshatter"] = { 2, 5, -45, 465 },
			["Dexorym|spineshatter"] = { 0, 6, -73, 465 },
			["Iamgooner|spineshatter"] = { 0, 6, -73, 465 },
			["Mblol|spineshatter"] = { 6, 0, 79, 465 },
			["Notagainqt|spineshatter"] = { 6, 0, 79, 577 },
			["Doko|spineshatter"] = { 0, 1, -15, 458 },
			["Walida|spineshatter"] = { 0, 1, -15, 458 },
		},
	},
}

