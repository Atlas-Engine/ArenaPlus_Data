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
	built = 1798210783,
	builtText = "2026-12-25 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Piratepete|raden"] = { 4, 4, 24, 336 },
			["Deedaniels|raden"] = { 2, 4, -19, 353 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 336 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 336 },
			["Skeletonzx|galakras"] = { 0, 1, -17, 336 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 415 },
			["Cconsequence|raden"] = { 14, 8, -20, 500 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 617 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 460 },
			["Zuragoo|pagle"] = { 5, 12, -25, 462 },
			["Jujubeanz|raden"] = { 4, 12, -54, 494 },
			["Piratepete|raden"] = { 7, 6, 55, 336 },
			["Daddypompum|raden"] = { 11, 1, 104, 580 },
			["Spongeboby|pagle"] = { 11, 1, 52, 578 },
			["Echodotx|raden"] = { 5, 6, 22, 427 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 516 },
			["Statticw|arugal-au"] = { 7, 4, 25, 516 },
			["Mikaylaa|raden"] = { 5, 5, -10, 516 },
			["Brètt|raden"] = { 2, 7, 31, 490 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 592 },
			["Zheani|raden"] = { 2, 6, -40, 527 },
			["Ggodg|pagle"] = { 1, 6, -4, 668 },
			["Deedaniels|raden"] = { 2, 4, -19, 353 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 488 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 624 },
			["Dankorbs|pagle"] = { 1, 3, -9, 666 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 336 },
			["Stattic|arugal-au"] = { 4, 0, 22, 482 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 336 },
			["Dominis|lei-shen"] = { 1, 2, 5, 502 },
			["Miposhká|lei-shen"] = { 1, 2, 15, 717 },
			["Savvy|immerseus"] = { 1, 2, 7, 696 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 336 },
			["Wongers|raden"] = { 1, 2, -4, 503 },
			["Champlock|raden"] = { 1, 1, -1, 598 },
			["Dankenelf|pagle"] = { 0, 2, -21, 692 },
			["Someidiot|raden"] = { 1, 1, -3, 597 },
			["Steezy|raden"] = { 0, 1, -8, 516 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 415 },
			["Cconsequence|raden"] = { 16, 8, -9, 500 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 617 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 460 },
			["Zuragoo|pagle"] = { 5, 12, -25, 462 },
			["Jujubeanz|raden"] = { 4, 12, -54, 494 },
			["Piratepete|raden"] = { 7, 6, 55, 336 },
			["Daddypompum|raden"] = { 11, 1, 104, 580 },
			["Spongeboby|pagle"] = { 11, 1, 52, 578 },
			["Echodotx|raden"] = { 5, 6, 22, 427 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 516 },
			["Statticw|arugal-au"] = { 7, 4, 25, 516 },
			["Mikaylaa|raden"] = { 5, 5, -10, 516 },
			["Stattic|arugal-au"] = { 10, 0, 42, 482 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 336 },
			["Brètt|raden"] = { 2, 7, 31, 490 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 592 },
			["Zheani|raden"] = { 2, 6, -40, 527 },
			["Ggodg|pagle"] = { 1, 6, -4, 668 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 717 },
			["Deedaniels|raden"] = { 2, 4, -19, 353 },
			["Savvy|immerseus"] = { 2, 4, 30, 696 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 488 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 624 },
			["Champlock|raden"] = { 1, 3, -9, 598 },
			["Dankorbs|pagle"] = { 1, 3, -9, 666 },
			["Euspy|raden"] = { 4, 0, 56, 743 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 827 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 336 },
			["Someidiot|raden"] = { 1, 3, -13, 597 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 1209 },
			["Dominis|lei-shen"] = { 1, 2, 5, 502 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 877 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 336 },
			["Totemzz|immerseus"] = { 0, 3, 0, 915 },
			["Westjet|raden"] = { 1, 2, 5, 876 },
			["Wongers|raden"] = { 1, 2, -4, 503 },
			["Dankenelf|pagle"] = { 0, 2, -21, 692 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 980 },
			["Blankisa|raden"] = { 0, 1, -4, 896 },
			["Chotter|pagle"] = { 0, 1, -1, 932 },
			["Isabellee|raden"] = { 0, 1, -3, 876 },
			["Knucklès|pagle"] = { 0, 1, -15, 1056 },
			["Steezy|raden"] = { 0, 1, -8, 516 },
		},
	},
}

