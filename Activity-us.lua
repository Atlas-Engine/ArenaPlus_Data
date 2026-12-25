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
	built = 1798203585,
	builtText = "2026-12-25 07:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 6, 86, 295 },
			["Echodotx|raden"] = { 5, 6, 22, 307 },
			["Piratepete|raden"] = { 4, 4, 24, 216 },
			["Dankenshroom|lei-shen"] = { 2, 5, -17, 340 },
			["Zuragoo|pagle"] = { 2, 5, -27, 342 },
			["Deedaniels|raden"] = { 2, 4, -19, 233 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 216 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 216 },
			["Skeletonzx|galakras"] = { 0, 1, -17, 216 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 295 },
			["Cconsequence|raden"] = { 14, 8, -20, 380 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 497 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 340 },
			["Zuragoo|pagle"] = { 5, 12, -25, 342 },
			["Jujubeanz|raden"] = { 4, 12, -54, 374 },
			["Piratepete|raden"] = { 7, 6, 55, 216 },
			["Daddypompum|raden"] = { 11, 1, 104, 460 },
			["Spongeboby|pagle"] = { 11, 1, 52, 458 },
			["Echodotx|raden"] = { 5, 6, 22, 307 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 396 },
			["Statticw|arugal-au"] = { 7, 4, 25, 396 },
			["Mikaylaa|raden"] = { 5, 5, -10, 396 },
			["Brètt|raden"] = { 2, 7, 31, 370 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 472 },
			["Zheani|raden"] = { 2, 6, -40, 407 },
			["Ggodg|pagle"] = { 1, 6, -4, 548 },
			["Deedaniels|raden"] = { 2, 4, -19, 233 },
			["Miposhká|lei-shen"] = { 2, 4, 39, 597 },
			["Savvy|immerseus"] = { 2, 4, 30, 576 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 368 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 504 },
			["Champlock|raden"] = { 1, 3, -9, 478 },
			["Dankorbs|pagle"] = { 1, 3, -9, 546 },
			["Euspy|raden"] = { 4, 0, 56, 623 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 216 },
			["Someidiot|raden"] = { 1, 3, -13, 477 },
			["Stattic|arugal-au"] = { 4, 0, 22, 362 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 216 },
			["Dominis|lei-shen"] = { 1, 2, 5, 382 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 216 },
			["Wongers|raden"] = { 1, 2, -4, 383 },
			["Dankenelf|pagle"] = { 0, 2, -21, 572 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 707 },
			["Steezy|raden"] = { 0, 1, -8, 396 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 295 },
			["Cconsequence|raden"] = { 16, 8, -9, 380 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 497 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 340 },
			["Zuragoo|pagle"] = { 5, 12, -25, 342 },
			["Jujubeanz|raden"] = { 4, 12, -54, 374 },
			["Piratepete|raden"] = { 7, 6, 55, 216 },
			["Daddypompum|raden"] = { 11, 1, 104, 460 },
			["Spongeboby|pagle"] = { 11, 1, 52, 458 },
			["Echodotx|raden"] = { 5, 6, 22, 307 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 396 },
			["Statticw|arugal-au"] = { 7, 4, 25, 396 },
			["Mikaylaa|raden"] = { 5, 5, -10, 396 },
			["Stattic|arugal-au"] = { 10, 0, 42, 362 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 216 },
			["Brètt|raden"] = { 2, 7, 31, 370 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 472 },
			["Zheani|raden"] = { 2, 6, -40, 407 },
			["Ggodg|pagle"] = { 1, 6, -4, 548 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 597 },
			["Deedaniels|raden"] = { 2, 4, -19, 233 },
			["Savvy|immerseus"] = { 2, 4, 30, 576 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 368 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 504 },
			["Champlock|raden"] = { 1, 3, -9, 478 },
			["Dankorbs|pagle"] = { 1, 3, -9, 546 },
			["Euspy|raden"] = { 4, 0, 56, 623 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 707 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 216 },
			["Someidiot|raden"] = { 1, 3, -13, 477 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 1089 },
			["Dominis|lei-shen"] = { 1, 2, 5, 382 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 757 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 216 },
			["Totemzz|immerseus"] = { 0, 3, 0, 795 },
			["Westjet|raden"] = { 1, 2, 5, 756 },
			["Wongers|raden"] = { 1, 2, -4, 383 },
			["Dankenelf|pagle"] = { 0, 2, -21, 572 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 860 },
			["Blankisa|raden"] = { 0, 1, -4, 776 },
			["Chotter|pagle"] = { 0, 1, -1, 812 },
			["Isabellee|raden"] = { 0, 1, -3, 756 },
			["Knucklès|pagle"] = { 0, 1, -15, 936 },
			["Steezy|raden"] = { 0, 1, -8, 396 },
		},
	},
}

