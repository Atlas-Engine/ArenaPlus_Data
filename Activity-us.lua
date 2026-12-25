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
	built = 1798196384,
	builtText = "2026-12-25 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 6, 86, 175 },
			["Piratepete|raden"] = { 4, 4, 24, 96 },
			["Gangzter|lei-shen"] = { 0, 7, 0, 96 },
			["Deedaniels|raden"] = { 2, 4, -19, 113 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 96 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 96 },
			["Skeletonzx|galakras"] = { 0, 1, -17, 96 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 175 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 220 },
			["Zuragoo|pagle"] = { 5, 12, -25, 222 },
			["Daddypompum|raden"] = { 11, 1, 104, 340 },
			["Spongeboby|pagle"] = { 11, 1, 52, 338 },
			["Echodotx|raden"] = { 5, 6, 22, 187 },
			["Jujubeanz|raden"] = { 3, 8, -27, 254 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 276 },
			["Statticw|arugal-au"] = { 7, 4, 25, 276 },
			["Piratepete|raden"] = { 5, 5, 34, 96 },
			["Brètt|raden"] = { 2, 7, 31, 250 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 352 },
			["Zheani|raden"] = { 2, 6, -40, 287 },
			["Gangzter|lei-shen"] = { 0, 7, 0, 96 },
			["Deedaniels|raden"] = { 2, 4, -19, 113 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 248 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 96 },
			["Stattic|arugal-au"] = { 4, 0, 22, 242 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 96 },
			["Dominis|lei-shen"] = { 1, 2, 5, 262 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 96 },
			["Wongers|raden"] = { 1, 2, -4, 263 },
			["Champlock|raden"] = { 1, 1, -1, 358 },
			["Someidiot|raden"] = { 1, 1, -3, 357 },
			["Cconsequence|raden"] = { 0, 1, -18, 260 },
			["Mikaylaa|raden"] = { 0, 1, -7, 276 },
			["Steezy|raden"] = { 0, 1, -8, 276 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 175 },
			["Cconsequence|raden"] = { 14, 8, -20, 260 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 377 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 220 },
			["Zuragoo|pagle"] = { 5, 12, -25, 222 },
			["Jujubeanz|raden"] = { 4, 12, -54, 254 },
			["Piratepete|raden"] = { 7, 6, 55, 96 },
			["Daddypompum|raden"] = { 11, 1, 104, 340 },
			["Spongeboby|pagle"] = { 11, 1, 52, 338 },
			["Echodotx|raden"] = { 5, 6, 22, 187 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 276 },
			["Statticw|arugal-au"] = { 7, 4, 25, 276 },
			["Mikaylaa|raden"] = { 5, 5, -10, 276 },
			["Stattic|arugal-au"] = { 10, 0, 42, 242 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 96 },
			["Brètt|raden"] = { 2, 7, 31, 250 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 352 },
			["Zheani|raden"] = { 2, 6, -40, 287 },
			["Gangzter|lei-shen"] = { 0, 7, 0, 96 },
			["Ggodg|pagle"] = { 1, 6, -4, 428 },
			["Deedaniels|raden"] = { 2, 4, -19, 113 },
			["Miposhká|lei-shen"] = { 2, 4, 39, 477 },
			["Savvy|immerseus"] = { 2, 4, 30, 456 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 248 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 384 },
			["Champlock|raden"] = { 1, 3, -9, 358 },
			["Dankorbs|pagle"] = { 1, 3, -9, 426 },
			["Euspy|raden"] = { 4, 0, 56, 503 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 587 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 96 },
			["Someidiot|raden"] = { 1, 3, -13, 357 },
			["Dominis|lei-shen"] = { 1, 2, 5, 262 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 637 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 96 },
			["Totemzz|immerseus"] = { 0, 3, 0, 675 },
			["Westjet|raden"] = { 1, 2, 5, 636 },
			["Wongers|raden"] = { 1, 2, -4, 263 },
			["Dankenelf|pagle"] = { 0, 2, -21, 452 },
			["Blankisa|raden"] = { 0, 1, -4, 656 },
			["Chotter|pagle"] = { 0, 1, -1, 692 },
			["Isabellee|raden"] = { 0, 1, -3, 636 },
			["Steezy|raden"] = { 0, 1, -8, 276 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Roaches|raden"] = { 15, 10, 84, 175 },
			["Cconsequence|raden"] = { 16, 8, -9, 260 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 377 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 220 },
			["Zuragoo|pagle"] = { 5, 12, -25, 222 },
			["Jujubeanz|raden"] = { 4, 12, -54, 254 },
			["Piratepete|raden"] = { 7, 6, 55, 96 },
			["Daddypompum|raden"] = { 11, 1, 104, 340 },
			["Spongeboby|pagle"] = { 11, 1, 52, 338 },
			["Echodotx|raden"] = { 5, 6, 22, 187 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 276 },
			["Statticw|arugal-au"] = { 7, 4, 25, 276 },
			["Mikaylaa|raden"] = { 5, 5, -10, 276 },
			["Stattic|arugal-au"] = { 10, 0, 42, 242 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 96 },
			["Brètt|raden"] = { 2, 7, 31, 250 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 352 },
			["Zheani|raden"] = { 2, 6, -40, 287 },
			["Gangzter|lei-shen"] = { 0, 7, 0, 96 },
			["Ggodg|pagle"] = { 1, 6, -4, 428 },
			["Miposhká|lei-shen"] = { 2, 5, 39, 477 },
			["Deedaniels|raden"] = { 2, 4, -19, 113 },
			["Savvy|immerseus"] = { 2, 4, 30, 456 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 248 },
			["Skeletonzx|galakras"] = { 2, 3, -35, 96 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 384 },
			["Champlock|raden"] = { 1, 3, -9, 358 },
			["Dankorbs|pagle"] = { 1, 3, -9, 426 },
			["Euspy|raden"] = { 4, 0, 56, 503 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 587 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 96 },
			["Someidiot|raden"] = { 1, 3, -13, 357 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 969 },
			["Dominis|lei-shen"] = { 1, 2, 5, 262 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 637 },
			["Totemzz|immerseus"] = { 0, 3, 0, 675 },
			["Westjet|raden"] = { 1, 2, 5, 636 },
			["Wongers|raden"] = { 1, 2, -4, 263 },
			["Bouddha|raden"] = { 2, 0, 14, 1356 },
			["Dankenelf|pagle"] = { 0, 2, -21, 452 },
			["Gooseus|pagle"] = { 2, 0, 25, 1429 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 740 },
			["Blankisa|raden"] = { 0, 1, -4, 656 },
			["Chotter|pagle"] = { 0, 1, -1, 692 },
			["Hewters|lei-shen"] = { 0, 1, -6, 1356 },
			["Isabellee|raden"] = { 0, 1, -3, 636 },
			["Knucklès|pagle"] = { 0, 1, -15, 816 },
			["Steezy|raden"] = { 0, 1, -8, 276 },
		},
	},
}

