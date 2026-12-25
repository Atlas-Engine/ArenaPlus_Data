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
	built = 1798217986,
	builtText = "2026-12-25 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 1, 0, 13, 94 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 1, 0, 13, 94 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 535 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 580 },
			["Zuragoo|pagle"] = { 5, 12, -25, 582 },
			["Daddypompum|raden"] = { 11, 1, 104, 700 },
			["Spongeboby|pagle"] = { 11, 1, 52, 698 },
			["Echodotx|raden"] = { 5, 6, 22, 547 },
			["Jujubeanz|raden"] = { 3, 8, -27, 614 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 636 },
			["Statticw|arugal-au"] = { 7, 4, 25, 636 },
			["Piratepete|raden"] = { 5, 5, 34, 456 },
			["Brètt|raden"] = { 2, 7, 31, 610 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 712 },
			["Zheani|raden"] = { 2, 6, -40, 647 },
			["Deedaniels|raden"] = { 2, 4, -19, 473 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 608 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 456 },
			["Stattic|arugal-au"] = { 4, 0, 22, 602 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 456 },
			["Dominis|lei-shen"] = { 1, 2, 5, 622 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 456 },
			["Wongers|raden"] = { 1, 2, -4, 623 },
			["Champlock|raden"] = { 1, 1, -1, 718 },
			["Someidiot|raden"] = { 1, 1, -3, 717 },
			["Cconsequence|raden"] = { 0, 1, -18, 620 },
			["Crossottar|pagle"] = { 1, 0, 13, 94 },
			["Mikaylaa|raden"] = { 0, 1, -7, 636 },
			["Steezy|raden"] = { 0, 1, -8, 636 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 535 },
			["Cconsequence|raden"] = { 16, 8, -9, 620 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 737 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 580 },
			["Zuragoo|pagle"] = { 5, 12, -25, 582 },
			["Jujubeanz|raden"] = { 4, 12, -54, 614 },
			["Piratepete|raden"] = { 7, 6, 55, 456 },
			["Daddypompum|raden"] = { 11, 1, 104, 700 },
			["Spongeboby|pagle"] = { 11, 1, 52, 698 },
			["Echodotx|raden"] = { 5, 6, 22, 547 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 636 },
			["Statticw|arugal-au"] = { 7, 4, 25, 636 },
			["Mikaylaa|raden"] = { 5, 5, -10, 636 },
			["Stattic|arugal-au"] = { 10, 0, 42, 602 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 456 },
			["Brètt|raden"] = { 2, 7, 31, 610 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 712 },
			["Zheani|raden"] = { 2, 6, -40, 647 },
			["Ggodg|pagle"] = { 1, 6, -4, 788 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 837 },
			["Deedaniels|raden"] = { 2, 4, -19, 473 },
			["Savvy|immerseus"] = { 2, 4, 30, 816 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 608 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 744 },
			["Champlock|raden"] = { 1, 3, -9, 718 },
			["Dankorbs|pagle"] = { 1, 3, -9, 786 },
			["Euspy|raden"] = { 4, 0, 56, 863 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 947 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 456 },
			["Someidiot|raden"] = { 1, 3, -13, 717 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 1329 },
			["Dominis|lei-shen"] = { 1, 2, 5, 622 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 997 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 456 },
			["Totemzz|immerseus"] = { 0, 3, 0, 1035 },
			["Westjet|raden"] = { 1, 2, 5, 996 },
			["Wongers|raden"] = { 1, 2, -4, 623 },
			["Dankenelf|pagle"] = { 0, 2, -21, 812 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 1100 },
			["Blankisa|raden"] = { 0, 1, -4, 1016 },
			["Chotter|pagle"] = { 0, 1, -1, 1052 },
			["Crossottar|pagle"] = { 1, 0, 13, 94 },
			["Isabellee|raden"] = { 0, 1, -3, 996 },
			["Knucklès|pagle"] = { 0, 1, -15, 1176 },
			["Steezy|raden"] = { 0, 1, -8, 636 },
		},
	},
}

