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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1798221587,
	builtText = "2026-12-25 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 1, 0, 13, 154 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 1, 0, 13, 154 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 9, 86, 595 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 640 },
			["Zuragoo|pagle"] = { 5, 12, -25, 642 },
			["Echodotx|raden"] = { 5, 6, 22, 607 },
			["Jujubeanz|raden"] = { 3, 8, -27, 674 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 696 },
			["Statticw|arugal-au"] = { 7, 4, 25, 696 },
			["Piratepete|raden"] = { 5, 5, 34, 516 },
			["Brètt|raden"] = { 2, 7, 31, 670 },
			["Zheani|raden"] = { 2, 6, -40, 707 },
			["Deedaniels|raden"] = { 2, 4, -19, 533 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 668 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 516 },
			["Stattic|arugal-au"] = { 4, 0, 22, 662 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 516 },
			["Dominis|lei-shen"] = { 1, 2, 5, 682 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 516 },
			["Wongers|raden"] = { 1, 2, -4, 683 },
			["Cconsequence|raden"] = { 0, 1, -18, 680 },
			["Crossottar|pagle"] = { 1, 0, 13, 154 },
			["Mikaylaa|raden"] = { 0, 1, -7, 696 },
			["Steezy|raden"] = { 0, 1, -8, 696 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 595 },
			["Cconsequence|raden"] = { 16, 8, -9, 680 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 797 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 640 },
			["Zuragoo|pagle"] = { 5, 12, -25, 642 },
			["Jujubeanz|raden"] = { 4, 12, -54, 674 },
			["Piratepete|raden"] = { 7, 6, 55, 516 },
			["Daddypompum|raden"] = { 11, 1, 104, 760 },
			["Spongeboby|pagle"] = { 11, 1, 52, 758 },
			["Echodotx|raden"] = { 5, 6, 22, 607 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 696 },
			["Statticw|arugal-au"] = { 7, 4, 25, 696 },
			["Mikaylaa|raden"] = { 5, 5, -10, 696 },
			["Stattic|arugal-au"] = { 10, 0, 42, 662 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 516 },
			["Brètt|raden"] = { 2, 7, 31, 670 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 772 },
			["Zheani|raden"] = { 2, 6, -40, 707 },
			["Ggodg|pagle"] = { 1, 6, -4, 848 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 897 },
			["Deedaniels|raden"] = { 2, 4, -19, 533 },
			["Savvy|immerseus"] = { 2, 4, 30, 876 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 668 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 804 },
			["Champlock|raden"] = { 1, 3, -9, 778 },
			["Dankorbs|pagle"] = { 1, 3, -9, 846 },
			["Euspy|raden"] = { 4, 0, 56, 923 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 1007 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 516 },
			["Someidiot|raden"] = { 1, 3, -13, 777 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 1389 },
			["Dominis|lei-shen"] = { 1, 2, 5, 682 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 1057 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 516 },
			["Totemzz|immerseus"] = { 0, 3, 0, 1095 },
			["Westjet|raden"] = { 1, 2, 5, 1056 },
			["Wongers|raden"] = { 1, 2, -4, 683 },
			["Dankenelf|pagle"] = { 0, 2, -21, 872 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 1160 },
			["Blankisa|raden"] = { 0, 1, -4, 1076 },
			["Chotter|pagle"] = { 0, 1, -1, 1112 },
			["Crossottar|pagle"] = { 1, 0, 13, 154 },
			["Isabellee|raden"] = { 0, 1, -3, 1056 },
			["Knucklès|pagle"] = { 0, 1, -15, 1236 },
			["Steezy|raden"] = { 0, 1, -8, 696 },
		},
	},
}

