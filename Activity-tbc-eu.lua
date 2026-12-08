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
	built = 1796723960,
	builtText = "2026-12-08 04:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 26, 4, 58, 579 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 589 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 602 },
			["Clivv|spineshatter"] = { 12, 9, 36, 578 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 572 },
			["Nutcracky|spineshatter"] = { 9, 12, -6, 672 },
			["Quernx|spineshatter"] = { 18, 3, -3, 578 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 674 },
			["Koeter|spineshatter"] = { 6, 4, -25, 645 },
			["Tamár|spineshatter"] = { 6, 4, -26, 645 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 699 },
			["Premier|spineshatter"] = { 4, 5, -14, 700 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 679 },
			["Brubru|spineshatter"] = { 4, 1, 36, 648 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 666 },
			["Mfkaxx|spineshatter"] = { 1, 3, -6, 683 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 709 },
			["Skullords|spineshatter"] = { 0, 2, -21, 645 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 682 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 572 },
			["Mblol|spineshatter"] = { 4, 0, 21, 569 },
			["Brubru|spineshatter"] = { 0, 1, -11, 554 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Stupidänimal|spineshatter"] = { 28, 6, 21, 579 },
			["Ellilol|thunderstrike"] = { 16, 13, 40, 728 },
			["Grimroll|thunderstrike"] = { 10, 19, -141, 589 },
			["Shadøwsfall|thunderstrike"] = { 16, 13, 40, 732 },
			["Nutcracky|spineshatter"] = { 11, 16, -32, 672 },
			["Carrÿ|spineshatter"] = { 12, 11, -55, 602 },
			["Clivv|spineshatter"] = { 12, 9, 36, 578 },
			["Daisyqt|spineshatter"] = { 12, 9, 36, 572 },
			["Quernx|spineshatter"] = { 18, 3, -3, 578 },
			["Defaulto|spineshatter"] = { 16, 4, 30, 736 },
			["Visender|spineshatter"] = { 16, 4, 112, 738 },
			["Darkmid|spineshatter"] = { 9, 6, -19, 674 },
			["Tìes|spineshatter"] = { 10, 3, 61, 755 },
			["Imgæy|spineshatter"] = { 10, 2, 76, 825 },
			["Primár|spineshatter"] = { 10, 2, 85, 825 },
			["Sonickan|thunderstrike"] = { 8, 4, 41, 721 },
			["Delivers|spineshatter"] = { 6, 5, -11, 825 },
			["Druidcoachx|spineshatter"] = { 6, 5, -35, 831 },
			["Nosoxx|thunderstrike"] = { 7, 4, 30, 781 },
			["Koeter|spineshatter"] = { 6, 4, -25, 645 },
			["Luxani|spineshatter"] = { 8, 2, -14, 1051 },
			["Tamár|spineshatter"] = { 6, 4, -26, 645 },
			["Weavex|spineshatter"] = { 8, 2, -12, 1030 },
			["Enhbeastx|spineshatter"] = { 4, 5, -11, 699 },
			["Premier|spineshatter"] = { 4, 5, -14, 700 },
			["Forksache|spineshatter"] = { 5, 3, 16, 750 },
			["Ggnextdisc|spineshatter"] = { 4, 4, -32, 956 },
			["Milevabog|spineshatter"] = { 4, 4, -22, 958 },
			["Nennx|spineshatter"] = { 5, 3, 23, 772 },
			["Anhedønia|spineshatter"] = { 3, 4, -59, 679 },
			["Mfkaxx|spineshatter"] = { 1, 6, -45, 683 },
			["Skullords|spineshatter"] = { 0, 7, -64, 645 },
			["Brubru|spineshatter"] = { 4, 1, 36, 648 },
			["Lorsh|spineshatter"] = { 4, 1, 33, 666 },
			["Ghossupipper|spineshatter"] = { 1, 2, -1, 709 },
			["Djznx|thunderstrike"] = { 2, 0, 30, 1032 },
			["Izabelyrg|spineshatter"] = { 1, 1, -15, 883 },
			["Maraani|thunderstrike"] = { 2, 0, 29, 1005 },
			["Weatherboy|spineshatter"] = { 0, 2, -25, 682 },
			["Xiaohong|spineshatter"] = { 1, 1, -10, 907 },
		},
		[2] = {
			["Vemma|spineshatter"] = { 7, 1, 50, 572 },
			["Mblol|spineshatter"] = { 4, 0, 21, 569 },
			["Brubru|spineshatter"] = { 0, 1, -11, 554 },
		},
	},
}

