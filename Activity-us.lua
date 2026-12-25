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
	built = 1798225188,
	builtText = "2026-12-25 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 13, 11, 144, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 13, 11, 144, 36 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 14, 11, 157, 36 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 14, 11, 157, 36 },
			["Roaches|raden"] = { 12, 6, 86, 655 },
			["Echodotx|raden"] = { 5, 6, 22, 667 },
			["Piratepete|raden"] = { 4, 4, 24, 576 },
			["Dankenshroom|lei-shen"] = { 2, 5, -17, 700 },
			["Zuragoo|pagle"] = { 2, 5, -27, 702 },
			["Deedaniels|raden"] = { 2, 4, -19, 593 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 576 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 576 },
			["Skeletonzx|galakras"] = { 0, 1, -17, 576 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 14, 11, 157, 36 },
			["Roaches|raden"] = { 15, 10, 84, 655 },
			["Cconsequence|raden"] = { 16, 8, -9, 740 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 857 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 700 },
			["Zuragoo|pagle"] = { 5, 12, -25, 702 },
			["Jujubeanz|raden"] = { 4, 12, -54, 734 },
			["Piratepete|raden"] = { 7, 6, 55, 576 },
			["Daddypompum|raden"] = { 11, 1, 104, 820 },
			["Spongeboby|pagle"] = { 11, 1, 52, 818 },
			["Echodotx|raden"] = { 5, 6, 22, 667 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 756 },
			["Statticw|arugal-au"] = { 7, 4, 25, 756 },
			["Mikaylaa|raden"] = { 5, 5, -10, 756 },
			["Stattic|arugal-au"] = { 10, 0, 42, 722 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 576 },
			["Brètt|raden"] = { 2, 7, 31, 730 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 832 },
			["Zheani|raden"] = { 2, 6, -40, 767 },
			["Ggodg|pagle"] = { 1, 6, -4, 908 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 957 },
			["Deedaniels|raden"] = { 2, 4, -19, 593 },
			["Savvy|immerseus"] = { 2, 4, 30, 936 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 728 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 864 },
			["Champlock|raden"] = { 1, 3, -9, 838 },
			["Dankorbs|pagle"] = { 1, 3, -9, 906 },
			["Euspy|raden"] = { 4, 0, 56, 983 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 1067 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 576 },
			["Someidiot|raden"] = { 1, 3, -13, 837 },
			["Dominis|lei-shen"] = { 1, 2, 5, 742 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 1117 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 576 },
			["Totemzz|immerseus"] = { 0, 3, 0, 1155 },
			["Westjet|raden"] = { 1, 2, 5, 1116 },
			["Wongers|raden"] = { 1, 2, -4, 743 },
			["Dankenelf|pagle"] = { 0, 2, -21, 932 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 1220 },
			["Blankisa|raden"] = { 0, 1, -4, 1136 },
			["Chotter|pagle"] = { 0, 1, -1, 1172 },
			["Isabellee|raden"] = { 0, 1, -3, 1116 },
			["Knucklès|pagle"] = { 0, 1, -15, 1296 },
			["Steezy|raden"] = { 0, 1, -8, 756 },
		},
	},
}

