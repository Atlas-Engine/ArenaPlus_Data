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
	built = 1798207184,
	builtText = "2026-12-25 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 6, 86, 355 },
			["Piratepete|raden"] = { 4, 4, 24, 276 },
			["Deedaniels|raden"] = { 2, 4, -19, 293 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 276 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 276 },
			["Skeletonzx|galakras"] = { 0, 1, -17, 276 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 355 },
			["Cconsequence|raden"] = { 14, 8, -20, 440 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 557 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 400 },
			["Zuragoo|pagle"] = { 5, 12, -25, 402 },
			["Jujubeanz|raden"] = { 4, 12, -54, 434 },
			["Piratepete|raden"] = { 7, 6, 55, 276 },
			["Daddypompum|raden"] = { 11, 1, 104, 520 },
			["Spongeboby|pagle"] = { 11, 1, 52, 518 },
			["Echodotx|raden"] = { 5, 6, 22, 367 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 456 },
			["Statticw|arugal-au"] = { 7, 4, 25, 456 },
			["Mikaylaa|raden"] = { 5, 5, -10, 456 },
			["Brètt|raden"] = { 2, 7, 31, 430 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 532 },
			["Zheani|raden"] = { 2, 6, -40, 467 },
			["Ggodg|pagle"] = { 1, 6, -4, 608 },
			["Deedaniels|raden"] = { 2, 4, -19, 293 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 428 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 564 },
			["Champlock|raden"] = { 1, 3, -9, 538 },
			["Dankorbs|pagle"] = { 1, 3, -9, 606 },
			["Euspy|raden"] = { 4, 0, 56, 683 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 276 },
			["Someidiot|raden"] = { 1, 3, -13, 537 },
			["Stattic|arugal-au"] = { 4, 0, 22, 422 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 276 },
			["Dominis|lei-shen"] = { 1, 2, 5, 442 },
			["Miposhká|lei-shen"] = { 1, 2, 15, 657 },
			["Savvy|immerseus"] = { 1, 2, 7, 636 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 276 },
			["Wongers|raden"] = { 1, 2, -4, 443 },
			["Dankenelf|pagle"] = { 0, 2, -21, 632 },
			["Steezy|raden"] = { 0, 1, -8, 456 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 355 },
			["Cconsequence|raden"] = { 16, 8, -9, 440 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 557 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 400 },
			["Zuragoo|pagle"] = { 5, 12, -25, 402 },
			["Jujubeanz|raden"] = { 4, 12, -54, 434 },
			["Piratepete|raden"] = { 7, 6, 55, 276 },
			["Daddypompum|raden"] = { 11, 1, 104, 520 },
			["Spongeboby|pagle"] = { 11, 1, 52, 518 },
			["Echodotx|raden"] = { 5, 6, 22, 367 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 456 },
			["Statticw|arugal-au"] = { 7, 4, 25, 456 },
			["Mikaylaa|raden"] = { 5, 5, -10, 456 },
			["Stattic|arugal-au"] = { 10, 0, 42, 422 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 276 },
			["Brètt|raden"] = { 2, 7, 31, 430 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 532 },
			["Zheani|raden"] = { 2, 6, -40, 467 },
			["Ggodg|pagle"] = { 1, 6, -4, 608 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 657 },
			["Deedaniels|raden"] = { 2, 4, -19, 293 },
			["Savvy|immerseus"] = { 2, 4, 30, 636 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 428 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 564 },
			["Champlock|raden"] = { 1, 3, -9, 538 },
			["Dankorbs|pagle"] = { 1, 3, -9, 606 },
			["Euspy|raden"] = { 4, 0, 56, 683 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 767 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 276 },
			["Someidiot|raden"] = { 1, 3, -13, 537 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 1149 },
			["Dominis|lei-shen"] = { 1, 2, 5, 442 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 817 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 276 },
			["Totemzz|immerseus"] = { 0, 3, 0, 855 },
			["Westjet|raden"] = { 1, 2, 5, 816 },
			["Wongers|raden"] = { 1, 2, -4, 443 },
			["Dankenelf|pagle"] = { 0, 2, -21, 632 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 920 },
			["Blankisa|raden"] = { 0, 1, -4, 836 },
			["Chotter|pagle"] = { 0, 1, -1, 872 },
			["Isabellee|raden"] = { 0, 1, -3, 816 },
			["Knucklès|pagle"] = { 0, 1, -15, 996 },
			["Steezy|raden"] = { 0, 1, -8, 456 },
		},
	},
}

