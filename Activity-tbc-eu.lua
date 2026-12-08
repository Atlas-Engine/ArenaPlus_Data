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
	built = 1796709565,
	builtText = "2026-12-08 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 7, 2, -27, 338 },
			["Stupidänimal|spineshatter"] = { 7, 2, -26, 339 },
			["Clivv|spineshatter"] = { 5, 3, 29, 338 },
			["Daisyqt|spineshatter"] = { 5, 3, 29, 332 },
			["Grimroll|thunderstrike"] = { 1, 7, -34, 349 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 332 },
			["Mblol|spineshatter"] = { 3, 0, 14, 329 },
			["Brubru|spineshatter"] = { 0, 1, -11, 314 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 339 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 349 },
			["Shadøwsfall|thunderstrike"] = { 15, 13, 35, 493 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 432 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 362 },
			["Ellilol|thunderstrike"] = { 11, 12, -4, 488 },
			["Clivv|spineshatter"] = { 12, 9, 36, 338 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 332 },
			["Quernx|spineshatter"] = { 18, 3, -3, 338 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 434 },
			["Tìes|spineshatter"] = { 10, 3, 61, 515 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 585 },
			["Primár|spineshatter"] = { 10, 2, 85, 585 },
			["Delivers|spineshatter"] = { 6, 5, -11, 585 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 591 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 541 },
			["Sonickan|thunderstrike"] = { 7, 4, 39, 481 },
			["Koeter|spineshatter"] = { 6, 4, -25, 405 },
			["Tamár|spineshatter"] = { 6, 4, -26, 405 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 459 },
			["Premier|spineshatter"] = { 4, 5, -14, 460 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 496 },
			["Forksache|spineshatter"] = { 5, 3, 16, 511 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 716 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 718 },
			["Nennx|spineshatter"] = { 5, 3, 23, 533 },
			["Visender|spineshatter"] = { 4, 4, 20, 498 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 439 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 443 },
			["Brubru|spineshatter"] = { 4, 1, 36, 409 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 426 },
			["Skullords|spineshatter"] = { 0, 5, -52, 405 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 469 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 643 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 442 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 667 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 332 },
			["Mblol|spineshatter"] = { 4, 0, 21, 329 },
			["Brubru|spineshatter"] = { 0, 1, -11, 314 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 339 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 488 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 349 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 493 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 432 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 362 },
			["Clivv|spineshatter"] = { 12, 9, 36, 338 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 332 },
			["Quernx|spineshatter"] = { 18, 3, -3, 338 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 496 },
			["Visender|spineshatter"] = { 16, 4, 112, 498 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 434 },
			["Tìes|spineshatter"] = { 10, 3, 61, 515 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 585 },
			["Primár|spineshatter"] = { 10, 2, 85, 585 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 481 },
			["Delivers|spineshatter"] = { 6, 5, -11, 585 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 591 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 541 },
			["Koeter|spineshatter"] = { 6, 4, -25, 405 },
			["Luxani|spineshatter"] = { 8, 2, -14, 811 },
			["Tamár|spineshatter"] = { 6, 4, -26, 405 },
			["Weavex|spineshatter"] = { 8, 2, -12, 790 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 459 },
			["Premier|spineshatter"] = { 4, 5, -14, 460 },
			["Forksache|spineshatter"] = { 5, 3, 16, 511 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 716 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 718 },
			["Nennx|spineshatter"] = { 5, 3, 23, 533 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 439 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 443 },
			["Skullords|spineshatter"] = { 0, 7, -64, 405 },
			["Brubru|spineshatter"] = { 4, 1, 36, 409 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 426 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 469 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 792 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 643 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 765 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 442 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 667 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 332 },
			["Mblol|spineshatter"] = { 4, 0, 21, 329 },
			["Brubru|spineshatter"] = { 0, 1, -11, 314 },
		},
	},
}

