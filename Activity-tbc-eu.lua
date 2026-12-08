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
	built = 1796720359,
	builtText = "2026-12-08 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 26, 4, 58, 519 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 529 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 542 },
			["Clivv|spineshatter"] = { 12, 9, 36, 518 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 512 },
			["Nutcracky|spineshatter"] = { 9, 12, -6, 612 },
			["Quernx|spineshatter"] = { 18, 3, -3, 518 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 614 },
			["Ellilol|thunderstrike"] = { 2, 9, -71, 668 },
			["Koeter|spineshatter"] = { 6, 4, -25, 585 },
			["Tamár|spineshatter"] = { 6, 4, -26, 585 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 639 },
			["Premier|spineshatter"] = { 4, 5, -14, 640 },
			["Tìes|spineshatter"] = { 8, 1, 76, 695 },
			["Defaulto|spineshatter"] = { 4, 4, -11, 676 },
			["Forksache|spineshatter"] = { 5, 3, 16, 690 },
			["Nennx|spineshatter"] = { 5, 3, 23, 712 },
			["Sonickan|thunderstrike"] = { 5, 3, 35, 661 },
			["Visender|spineshatter"] = { 4, 4, 20, 678 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 619 },
			["Brubru|spineshatter"] = { 4, 1, 36, 588 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 606 },
			["Mfkaxx|spineshatter"] = { 1, 3, -6, 623 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 649 },
			["Shadøwsfall|thunderstrike"] = { 0, 2, -29, 672 },
			["Skullords|spineshatter"] = { 0, 2, -21, 585 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 622 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 512 },
			["Mblol|spineshatter"] = { 4, 0, 21, 509 },
			["Brubru|spineshatter"] = { 0, 1, -11, 494 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 519 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 668 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 529 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 672 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 612 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 542 },
			["Clivv|spineshatter"] = { 12, 9, 36, 518 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 512 },
			["Quernx|spineshatter"] = { 18, 3, -3, 518 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 676 },
			["Visender|spineshatter"] = { 16, 4, 112, 678 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 614 },
			["Tìes|spineshatter"] = { 10, 3, 61, 695 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 765 },
			["Primár|spineshatter"] = { 10, 2, 85, 765 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 661 },
			["Delivers|spineshatter"] = { 6, 5, -11, 765 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 771 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 721 },
			["Koeter|spineshatter"] = { 6, 4, -25, 585 },
			["Luxani|spineshatter"] = { 8, 2, -14, 991 },
			["Tamár|spineshatter"] = { 6, 4, -26, 585 },
			["Weavex|spineshatter"] = { 8, 2, -12, 970 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 639 },
			["Premier|spineshatter"] = { 4, 5, -14, 640 },
			["Forksache|spineshatter"] = { 5, 3, 16, 690 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 896 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 898 },
			["Nennx|spineshatter"] = { 5, 3, 23, 712 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 619 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 623 },
			["Skullords|spineshatter"] = { 0, 7, -64, 585 },
			["Brubru|spineshatter"] = { 4, 1, 36, 588 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 606 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 649 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 972 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 823 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 945 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 622 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 847 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 512 },
			["Mblol|spineshatter"] = { 4, 0, 21, 509 },
			["Brubru|spineshatter"] = { 0, 1, -11, 494 },
		},
	},
}

