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
	built = 1798228790,
	builtText = "2026-12-25 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 1, 2, -9, 37 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 14, 13, 135, 37 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 15, 13, 148, 37 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 15, 13, 148, 37 },
			["Roaches|raden"] = { 12, 6, 86, 715 },
			["Piratepete|raden"] = { 4, 4, 24, 636 },
			["Deedaniels|raden"] = { 2, 4, -19, 653 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 636 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 636 },
			["Skeletonzx|galakras"] = { 0, 1, -17, 636 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 15, 13, 148, 37 },
			["Roaches|raden"] = { 15, 10, 84, 715 },
			["Cconsequence|raden"] = { 16, 8, -9, 800 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 917 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 760 },
			["Zuragoo|pagle"] = { 5, 12, -25, 762 },
			["Jujubeanz|raden"] = { 4, 12, -54, 794 },
			["Piratepete|raden"] = { 7, 6, 55, 636 },
			["Daddypompum|raden"] = { 11, 1, 104, 880 },
			["Spongeboby|pagle"] = { 11, 1, 52, 879 },
			["Echodotx|raden"] = { 5, 6, 22, 727 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 816 },
			["Statticw|arugal-au"] = { 7, 4, 25, 816 },
			["Mikaylaa|raden"] = { 5, 5, -10, 816 },
			["Stattic|arugal-au"] = { 10, 0, 42, 782 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 636 },
			["Brètt|raden"] = { 2, 7, 31, 790 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 892 },
			["Zheani|raden"] = { 2, 6, -40, 827 },
			["Ggodg|pagle"] = { 1, 6, -4, 968 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 1017 },
			["Deedaniels|raden"] = { 2, 4, -19, 653 },
			["Savvy|immerseus"] = { 2, 4, 30, 996 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 789 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 924 },
			["Champlock|raden"] = { 1, 3, -9, 898 },
			["Dankorbs|pagle"] = { 1, 3, -9, 966 },
			["Euspy|raden"] = { 4, 0, 56, 1043 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 1127 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 636 },
			["Someidiot|raden"] = { 1, 3, -13, 897 },
			["Dominis|lei-shen"] = { 1, 2, 5, 802 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 1177 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 636 },
			["Totemzz|immerseus"] = { 0, 3, 0, 1216 },
			["Westjet|raden"] = { 1, 2, 5, 1176 },
			["Wongers|raden"] = { 1, 2, -4, 803 },
			["Dankenelf|pagle"] = { 0, 2, -21, 992 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 1280 },
			["Blankisa|raden"] = { 0, 1, -4, 1196 },
			["Chotter|pagle"] = { 0, 1, -1, 1232 },
			["Isabellee|raden"] = { 0, 1, -3, 1176 },
			["Knucklès|pagle"] = { 0, 1, -15, 1356 },
			["Steezy|raden"] = { 0, 1, -8, 816 },
		},
	},
}

