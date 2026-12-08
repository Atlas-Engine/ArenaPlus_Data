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
	built = 1796713162,
	builtText = "2026-12-08 01:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 399 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 409 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 492 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 422 },
			["Clivv|spineshatter"] = { 12, 9, 36, 398 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 392 },
			["Quernx|spineshatter"] = { 18, 3, -3, 398 },
			["Ellilol|thunderstrike"] = { 8, 12, -24, 548 },
			["Shadøwsfall|thunderstrike"] = { 8, 12, -24, 553 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 494 },
			["Tìes|spineshatter"] = { 10, 3, 61, 575 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 645 },
			["Primár|spineshatter"] = { 10, 2, 85, 645 },
			["Delivers|spineshatter"] = { 6, 5, -11, 645 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 651 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 601 },
			["Sonickan|thunderstrike"] = { 7, 4, 39, 541 },
			["Koeter|spineshatter"] = { 6, 4, -25, 465 },
			["Tamár|spineshatter"] = { 6, 4, -26, 465 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 519 },
			["Premier|spineshatter"] = { 4, 5, -14, 520 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 556 },
			["Forksache|spineshatter"] = { 5, 3, 16, 570 },
			["Nennx|spineshatter"] = { 5, 3, 23, 593 },
			["Visender|spineshatter"] = { 4, 4, 20, 558 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 499 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 503 },
			["Brubru|spineshatter"] = { 4, 1, 36, 469 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 486 },
			["Skullords|spineshatter"] = { 0, 5, -52, 465 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 529 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 703 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 502 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 392 },
			["Mblol|spineshatter"] = { 4, 0, 21, 389 },
			["Brubru|spineshatter"] = { 0, 1, -11, 374 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 399 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 548 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 409 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 553 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 492 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 422 },
			["Clivv|spineshatter"] = { 12, 9, 36, 398 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 392 },
			["Quernx|spineshatter"] = { 18, 3, -3, 398 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 556 },
			["Visender|spineshatter"] = { 16, 4, 112, 558 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 494 },
			["Tìes|spineshatter"] = { 10, 3, 61, 575 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 645 },
			["Primár|spineshatter"] = { 10, 2, 85, 645 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 541 },
			["Delivers|spineshatter"] = { 6, 5, -11, 645 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 651 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 601 },
			["Koeter|spineshatter"] = { 6, 4, -25, 465 },
			["Luxani|spineshatter"] = { 8, 2, -14, 871 },
			["Tamár|spineshatter"] = { 6, 4, -26, 465 },
			["Weavex|spineshatter"] = { 8, 2, -12, 850 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 519 },
			["Premier|spineshatter"] = { 4, 5, -14, 520 },
			["Forksache|spineshatter"] = { 5, 3, 16, 570 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 776 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 778 },
			["Nennx|spineshatter"] = { 5, 3, 23, 593 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 499 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 503 },
			["Skullords|spineshatter"] = { 0, 7, -64, 465 },
			["Brubru|spineshatter"] = { 4, 1, 36, 469 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 486 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 529 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 852 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 703 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 825 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 502 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 727 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 392 },
			["Mblol|spineshatter"] = { 4, 0, 21, 389 },
			["Brubru|spineshatter"] = { 0, 1, -11, 374 },
		},
	},
}

