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
	built = 1798199986,
	builtText = "2026-12-25 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Piratepete|raden"] = { 4, 4, 24, 156 },
			["Gangzter|lei-shen"] = { 0, 7, 0, 156 },
			["Deedaniels|raden"] = { 2, 4, -19, 173 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 156 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 156 },
			["Skeletonzx|galakras"] = { 0, 1, -17, 156 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 9, 86, 235 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 280 },
			["Zuragoo|pagle"] = { 5, 12, -25, 282 },
			["Echodotx|raden"] = { 5, 6, 22, 247 },
			["Jujubeanz|raden"] = { 3, 8, -27, 314 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 336 },
			["Statticw|arugal-au"] = { 7, 4, 25, 336 },
			["Piratepete|raden"] = { 5, 5, 34, 156 },
			["Brètt|raden"] = { 2, 7, 31, 310 },
			["Zheani|raden"] = { 2, 6, -40, 347 },
			["Gangzter|lei-shen"] = { 0, 7, 0, 156 },
			["Deedaniels|raden"] = { 2, 4, -19, 173 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 308 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 156 },
			["Stattic|arugal-au"] = { 4, 0, 22, 302 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 156 },
			["Dominis|lei-shen"] = { 1, 2, 5, 322 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 156 },
			["Wongers|raden"] = { 1, 2, -4, 323 },
			["Cconsequence|raden"] = { 0, 1, -18, 320 },
			["Mikaylaa|raden"] = { 0, 1, -7, 336 },
			["Steezy|raden"] = { 0, 1, -8, 336 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 235 },
			["Cconsequence|raden"] = { 14, 8, -20, 320 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 437 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 280 },
			["Zuragoo|pagle"] = { 5, 12, -25, 282 },
			["Jujubeanz|raden"] = { 4, 12, -54, 314 },
			["Piratepete|raden"] = { 7, 6, 55, 156 },
			["Daddypompum|raden"] = { 11, 1, 104, 400 },
			["Spongeboby|pagle"] = { 11, 1, 52, 398 },
			["Echodotx|raden"] = { 5, 6, 22, 247 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 336 },
			["Statticw|arugal-au"] = { 7, 4, 25, 336 },
			["Mikaylaa|raden"] = { 5, 5, -10, 336 },
			["Stattic|arugal-au"] = { 10, 0, 42, 302 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 156 },
			["Brètt|raden"] = { 2, 7, 31, 310 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 412 },
			["Zheani|raden"] = { 2, 6, -40, 347 },
			["Gangzter|lei-shen"] = { 0, 7, 0, 156 },
			["Ggodg|pagle"] = { 1, 6, -4, 488 },
			["Deedaniels|raden"] = { 2, 4, -19, 173 },
			["Miposhká|lei-shen"] = { 2, 4, 39, 537 },
			["Savvy|immerseus"] = { 2, 4, 30, 516 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 308 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 444 },
			["Champlock|raden"] = { 1, 3, -9, 418 },
			["Dankorbs|pagle"] = { 1, 3, -9, 486 },
			["Euspy|raden"] = { 4, 0, 56, 563 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 156 },
			["Someidiot|raden"] = { 1, 3, -13, 417 },
			["Dominis|lei-shen"] = { 1, 2, 5, 322 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 697 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 156 },
			["Westjet|raden"] = { 1, 2, 5, 696 },
			["Wongers|raden"] = { 1, 2, -4, 323 },
			["Dankenelf|pagle"] = { 0, 2, -21, 512 },
			["Blankisa|raden"] = { 0, 1, -4, 716 },
			["Feeldarkness|pagle"] = { 0, 1, 0, 647 },
			["Isabellee|raden"] = { 0, 1, -3, 696 },
			["Steezy|raden"] = { 0, 1, -8, 336 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 235 },
			["Cconsequence|raden"] = { 16, 8, -9, 320 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 437 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 280 },
			["Zuragoo|pagle"] = { 5, 12, -25, 282 },
			["Jujubeanz|raden"] = { 4, 12, -54, 314 },
			["Piratepete|raden"] = { 7, 6, 55, 156 },
			["Daddypompum|raden"] = { 11, 1, 104, 400 },
			["Spongeboby|pagle"] = { 11, 1, 52, 398 },
			["Echodotx|raden"] = { 5, 6, 22, 247 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 336 },
			["Statticw|arugal-au"] = { 7, 4, 25, 336 },
			["Mikaylaa|raden"] = { 5, 5, -10, 336 },
			["Stattic|arugal-au"] = { 10, 0, 42, 302 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 156 },
			["Brètt|raden"] = { 2, 7, 31, 310 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 412 },
			["Zheani|raden"] = { 2, 6, -40, 347 },
			["Gangzter|lei-shen"] = { 0, 7, 0, 156 },
			["Ggodg|pagle"] = { 1, 6, -4, 488 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 537 },
			["Deedaniels|raden"] = { 2, 4, -19, 173 },
			["Savvy|immerseus"] = { 2, 4, 30, 516 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 308 },
			["Skeletonzx|galakras"] = { 2, 3, -35, 156 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 444 },
			["Champlock|raden"] = { 1, 3, -9, 418 },
			["Dankorbs|pagle"] = { 1, 3, -9, 486 },
			["Euspy|raden"] = { 4, 0, 56, 563 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 647 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 156 },
			["Someidiot|raden"] = { 1, 3, -13, 417 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 1029 },
			["Dominis|lei-shen"] = { 1, 2, 5, 322 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 697 },
			["Totemzz|immerseus"] = { 0, 3, 0, 735 },
			["Westjet|raden"] = { 1, 2, 5, 696 },
			["Wongers|raden"] = { 1, 2, -4, 323 },
			["Bouddha|raden"] = { 2, 0, 14, 1416 },
			["Dankenelf|pagle"] = { 0, 2, -21, 512 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 800 },
			["Blankisa|raden"] = { 0, 1, -4, 716 },
			["Chotter|pagle"] = { 0, 1, -1, 752 },
			["Hewters|lei-shen"] = { 0, 1, -6, 1416 },
			["Isabellee|raden"] = { 0, 1, -3, 696 },
			["Knucklès|pagle"] = { 0, 1, -15, 876 },
			["Steezy|raden"] = { 0, 1, -8, 336 },
		},
	},
}

