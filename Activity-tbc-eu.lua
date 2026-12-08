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
	built = 1796705966,
	builtText = "2026-12-07 11:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 26, 4, 58, 279 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 289 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 302 },
			["Clivv|spineshatter"] = { 12, 9, 36, 278 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 272 },
			["Quernx|spineshatter"] = { 18, 3, -3, 278 },
			["Koeter|spineshatter"] = { 6, 4, -25, 345 },
			["Tamár|spineshatter"] = { 6, 4, -26, 345 },
			["Brubru|spineshatter"] = { 4, 1, 36, 349 },
			["Skullords|spineshatter"] = { 0, 2, -21, 345 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 272 },
			["Mblol|spineshatter"] = { 4, 0, 21, 269 },
			["Brubru|spineshatter"] = { 0, 1, -11, 254 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 279 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 428 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 289 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 433 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 372 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 302 },
			["Clivv|spineshatter"] = { 12, 9, 36, 278 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 272 },
			["Quernx|spineshatter"] = { 18, 3, -3, 278 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 374 },
			["Tìes|spineshatter"] = { 10, 3, 61, 455 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 525 },
			["Primár|spineshatter"] = { 10, 2, 85, 525 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 421 },
			["Delivers|spineshatter"] = { 6, 5, -11, 525 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 531 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 481 },
			["Koeter|spineshatter"] = { 6, 4, -25, 345 },
			["Tamár|spineshatter"] = { 6, 4, -26, 345 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 400 },
			["Premier|spineshatter"] = { 4, 5, -14, 400 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 436 },
			["Forksache|spineshatter"] = { 5, 3, 16, 451 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 656 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 658 },
			["Nennx|spineshatter"] = { 5, 3, 23, 473 },
			["Visender|spineshatter"] = { 4, 4, 20, 438 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 379 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 383 },
			["Brubru|spineshatter"] = { 4, 1, 36, 349 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 366 },
			["Skullords|spineshatter"] = { 0, 5, -52, 345 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 409 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 583 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 705 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 382 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 607 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 272 },
			["Mblol|spineshatter"] = { 4, 0, 21, 269 },
			["Brubru|spineshatter"] = { 0, 1, -11, 254 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 279 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 428 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 289 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 433 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 372 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 302 },
			["Clivv|spineshatter"] = { 12, 9, 36, 278 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 272 },
			["Quernx|spineshatter"] = { 18, 3, -3, 278 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 436 },
			["Visender|spineshatter"] = { 16, 4, 112, 438 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 374 },
			["Tìes|spineshatter"] = { 10, 3, 61, 455 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 525 },
			["Primár|spineshatter"] = { 10, 2, 85, 525 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 421 },
			["Delivers|spineshatter"] = { 6, 5, -11, 525 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 531 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 481 },
			["Koeter|spineshatter"] = { 6, 4, -25, 345 },
			["Luxani|spineshatter"] = { 8, 2, -14, 751 },
			["Tamár|spineshatter"] = { 6, 4, -26, 345 },
			["Weavex|spineshatter"] = { 8, 2, -12, 730 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 400 },
			["Premier|spineshatter"] = { 4, 5, -14, 400 },
			["Forksache|spineshatter"] = { 5, 3, 16, 451 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 656 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 658 },
			["Nennx|spineshatter"] = { 5, 3, 23, 473 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 379 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 383 },
			["Skullords|spineshatter"] = { 0, 7, -64, 345 },
			["Brubru|spineshatter"] = { 4, 1, 36, 349 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 366 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 409 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 732 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 583 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 705 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 382 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 607 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 272 },
			["Mblol|spineshatter"] = { 4, 0, 21, 269 },
			["Brubru|spineshatter"] = { 0, 1, -11, 254 },
		},
	},
}

