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
	built = 1798214385,
	builtText = "2026-12-25 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 1, 0, 13, 34 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 1, 0, 13, 34 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 1, 0, 13, 34 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 475 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 520 },
			["Zuragoo|pagle"] = { 5, 12, -25, 522 },
			["Cconsequence|raden"] = { 8, 8, -45, 560 },
			["Ihuntyourmum|arugal-au"] = { 8, 7, 12, 677 },
			["Daddypompum|raden"] = { 11, 1, 104, 640 },
			["Spongeboby|pagle"] = { 11, 1, 52, 638 },
			["Echodotx|raden"] = { 5, 6, 22, 487 },
			["Jujubeanz|raden"] = { 3, 8, -27, 554 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 576 },
			["Statticw|arugal-au"] = { 7, 4, 25, 576 },
			["Piratepete|raden"] = { 5, 5, 34, 396 },
			["Brètt|raden"] = { 2, 7, 31, 550 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 652 },
			["Mikaylaa|raden"] = { 5, 4, 4, 576 },
			["Zheani|raden"] = { 2, 6, -40, 587 },
			["Deedaniels|raden"] = { 2, 4, -19, 413 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 548 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 684 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 396 },
			["Stattic|arugal-au"] = { 4, 0, 22, 542 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 396 },
			["Dominis|lei-shen"] = { 1, 2, 5, 562 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 396 },
			["Wongers|raden"] = { 1, 2, -4, 563 },
			["Champlock|raden"] = { 1, 1, -1, 658 },
			["Someidiot|raden"] = { 1, 1, -3, 657 },
			["Crossottar|pagle"] = { 1, 0, 13, 34 },
			["Steezy|raden"] = { 0, 1, -8, 576 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 475 },
			["Cconsequence|raden"] = { 16, 8, -9, 560 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 677 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 520 },
			["Zuragoo|pagle"] = { 5, 12, -25, 522 },
			["Jujubeanz|raden"] = { 4, 12, -54, 554 },
			["Piratepete|raden"] = { 7, 6, 55, 396 },
			["Daddypompum|raden"] = { 11, 1, 104, 640 },
			["Spongeboby|pagle"] = { 11, 1, 52, 638 },
			["Echodotx|raden"] = { 5, 6, 22, 487 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 576 },
			["Statticw|arugal-au"] = { 7, 4, 25, 576 },
			["Mikaylaa|raden"] = { 5, 5, -10, 576 },
			["Stattic|arugal-au"] = { 10, 0, 42, 542 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 396 },
			["Brètt|raden"] = { 2, 7, 31, 550 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 652 },
			["Zheani|raden"] = { 2, 6, -40, 587 },
			["Ggodg|pagle"] = { 1, 6, -4, 728 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 777 },
			["Deedaniels|raden"] = { 2, 4, -19, 413 },
			["Savvy|immerseus"] = { 2, 4, 30, 756 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 548 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 684 },
			["Champlock|raden"] = { 1, 3, -9, 658 },
			["Dankorbs|pagle"] = { 1, 3, -9, 726 },
			["Euspy|raden"] = { 4, 0, 56, 803 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 887 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 396 },
			["Someidiot|raden"] = { 1, 3, -13, 657 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 1269 },
			["Dominis|lei-shen"] = { 1, 2, 5, 562 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 937 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 396 },
			["Totemzz|immerseus"] = { 0, 3, 0, 975 },
			["Westjet|raden"] = { 1, 2, 5, 936 },
			["Wongers|raden"] = { 1, 2, -4, 563 },
			["Dankenelf|pagle"] = { 0, 2, -21, 752 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 1040 },
			["Blankisa|raden"] = { 0, 1, -4, 956 },
			["Chotter|pagle"] = { 0, 1, -1, 992 },
			["Crossottar|pagle"] = { 1, 0, 13, 34 },
			["Isabellee|raden"] = { 0, 1, -3, 936 },
			["Knucklès|pagle"] = { 0, 1, -15, 1116 },
			["Steezy|raden"] = { 0, 1, -8, 576 },
		},
	},
}

