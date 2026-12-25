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
	built = 1798232391,
	builtText = "2026-12-25 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Zappytits|galakras"] = { 3, 1, 24, 12 },
			["Çøld|pagle"] = { 2, 1, 33, 56 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 14, 13, 135, 97 },
			["Zappytits|galakras"] = { 3, 1, 24, 12 },
			["Çøld|pagle"] = { 2, 1, 33, 56 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 40 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 15, 13, 148, 97 },
			["Zappytits|galakras"] = { 3, 1, 24, 12 },
			["Çøld|pagle"] = { 2, 1, 33, 56 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 40 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 15, 13, 148, 97 },
			["Piratepete|raden"] = { 4, 4, 24, 696 },
			["Deedaniels|raden"] = { 2, 4, -19, 713 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 696 },
			["Ynweaver|nazgrim"] = { 4, 0, 25, 696 },
			["Zappytits|galakras"] = { 3, 1, 24, 12 },
			["Çøld|pagle"] = { 2, 1, 33, 56 },
			["Miposhká|lei-shen"] = { 0, 1, 0, 40 },
			["Skeletonzx|galakras"] = { 0, 1, -17, 696 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 15, 13, 148, 97 },
			["Roaches|raden"] = { 15, 10, 84, 775 },
			["Cconsequence|raden"] = { 16, 8, -9, 860 },
			["Ihuntyourmum|arugal-au"] = { 14, 7, 56, 977 },
			["Dankenshroom|lei-shen"] = { 5, 12, -6, 820 },
			["Zuragoo|pagle"] = { 5, 12, -25, 822 },
			["Jujubeanz|raden"] = { 4, 12, -54, 854 },
			["Piratepete|raden"] = { 7, 6, 55, 696 },
			["Daddypompum|raden"] = { 11, 1, 104, 940 },
			["Spongeboby|pagle"] = { 11, 1, 52, 939 },
			["Echodotx|raden"] = { 5, 6, 22, 787 },
			["Juliuscaesar|pagle"] = { 7, 4, 41, 876 },
			["Statticw|arugal-au"] = { 7, 4, 25, 876 },
			["Mikaylaa|raden"] = { 5, 5, -10, 876 },
			["Stattic|arugal-au"] = { 10, 0, 42, 842 },
			["Ynweaver|nazgrim"] = { 10, 0, 47, 696 },
			["Brètt|raden"] = { 2, 7, 31, 850 },
			["Dankendwarf|pagle"] = { 5, 4, 24, 952 },
			["Miposhká|lei-shen"] = { 2, 6, 39, 40 },
			["Zheani|raden"] = { 2, 6, -40, 887 },
			["Ggodg|pagle"] = { 1, 6, -4, 1029 },
			["Deedaniels|raden"] = { 2, 4, -19, 713 },
			["Savvy|immerseus"] = { 2, 4, 30, 1056 },
			["Dêêdaniels|lei-shen"] = { 3, 2, 45, 849 },
			["Statticdr|arugal-au"] = { 3, 2, 23, 984 },
			["Champlock|raden"] = { 1, 3, -9, 958 },
			["Dankorbs|pagle"] = { 1, 3, -9, 1026 },
			["Euspy|raden"] = { 4, 0, 56, 1103 },
			["Feeldarkness|pagle"] = { 0, 4, 0, 1187 },
			["Iimahyadiloh|pagle"] = { 2, 2, 25, 696 },
			["Someidiot|raden"] = { 1, 3, -13, 957 },
			["Zappytits|galakras"] = { 3, 1, 24, 12 },
			["Çøld|pagle"] = { 2, 1, 33, 56 },
			["Dominis|lei-shen"] = { 1, 2, 5, 862 },
			["Mòónfirebeam|raden"] = { 1, 2, -17, 1237 },
			["Skeletonzx|galakras"] = { 2, 1, -10, 696 },
			["Totemzz|immerseus"] = { 0, 3, 0, 1276 },
			["Westjet|raden"] = { 1, 2, 5, 1236 },
			["Wongers|raden"] = { 1, 2, -4, 863 },
			["Dankenelf|pagle"] = { 0, 2, -21, 1052 },
			["Mythologic|nazgrim"] = { 2, 0, 22, 1340 },
			["Blankisa|raden"] = { 0, 1, -4, 1256 },
			["Chotter|pagle"] = { 0, 1, -1, 1292 },
			["Isabellee|raden"] = { 0, 1, -3, 1236 },
			["Knucklès|pagle"] = { 0, 1, -15, 1416 },
			["Steezy|raden"] = { 0, 1, -8, 876 },
		},
	},
}

