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
	built = 1796716762,
	builtText = "2026-12-08 02:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 459 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 469 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 552 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 482 },
			["Clivv|spineshatter"] = { 12, 9, 36, 458 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 452 },
			["Quernx|spineshatter"] = { 18, 3, -3, 458 },
			["Ellilol|thunderstrike"] = { 8, 12, -24, 608 },
			["Shadøwsfall|thunderstrike"] = { 8, 12, -24, 613 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 554 },
			["Tìes|spineshatter"] = { 10, 3, 61, 635 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 705 },
			["Primár|spineshatter"] = { 10, 2, 85, 705 },
			["Delivers|spineshatter"] = { 6, 5, -11, 705 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 711 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 661 },
			["Sonickan|thunderstrike"] = { 7, 4, 39, 601 },
			["Koeter|spineshatter"] = { 6, 4, -25, 525 },
			["Tamár|spineshatter"] = { 6, 4, -26, 525 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 579 },
			["Premier|spineshatter"] = { 4, 5, -14, 580 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 616 },
			["Forksache|spineshatter"] = { 5, 3, 16, 630 },
			["Nennx|spineshatter"] = { 5, 3, 23, 653 },
			["Visender|spineshatter"] = { 4, 4, 20, 618 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 559 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 563 },
			["Brubru|spineshatter"] = { 4, 1, 36, 529 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 546 },
			["Skullords|spineshatter"] = { 0, 5, -52, 525 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 589 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 562 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 452 },
			["Mblol|spineshatter"] = { 4, 0, 21, 449 },
			["Brubru|spineshatter"] = { 0, 1, -11, 434 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 459 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 608 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 469 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 613 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 552 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 482 },
			["Clivv|spineshatter"] = { 12, 9, 36, 458 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 452 },
			["Quernx|spineshatter"] = { 18, 3, -3, 458 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 616 },
			["Visender|spineshatter"] = { 16, 4, 112, 618 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 554 },
			["Tìes|spineshatter"] = { 10, 3, 61, 635 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 705 },
			["Primár|spineshatter"] = { 10, 2, 85, 705 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 601 },
			["Delivers|spineshatter"] = { 6, 5, -11, 705 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 711 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 661 },
			["Koeter|spineshatter"] = { 6, 4, -25, 525 },
			["Luxani|spineshatter"] = { 8, 2, -14, 931 },
			["Tamár|spineshatter"] = { 6, 4, -26, 525 },
			["Weavex|spineshatter"] = { 8, 2, -12, 910 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 579 },
			["Premier|spineshatter"] = { 4, 5, -14, 580 },
			["Forksache|spineshatter"] = { 5, 3, 16, 630 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 836 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 838 },
			["Nennx|spineshatter"] = { 5, 3, 23, 653 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 559 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 563 },
			["Skullords|spineshatter"] = { 0, 7, -64, 525 },
			["Brubru|spineshatter"] = { 4, 1, 36, 529 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 546 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 589 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 912 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 763 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 885 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 562 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 787 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 452 },
			["Mblol|spineshatter"] = { 4, 0, 21, 449 },
			["Brubru|spineshatter"] = { 0, 1, -11, 434 },
		},
	},
}

