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
	built = 1798750789,
	builtText = "2026-12-31 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Datittycuz|galakras"] = { 0, 1, -14, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Datittycuz|galakras"] = { 0, 1, -14, 35 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Hybridz|galakras"] = { 1, 1, 4, 346 },
			["Datittycuz|galakras"] = { 0, 1, -14, 35 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Alenaa|raden"] = { 21, 21, 891, 677 },
			["Dèèdaniels|lei-shen"] = { 20, 19, 42, 718 },
			["Zurrago|pagle"] = { 7, 14, -9, 616 },
			["Statticmw|arugal-au"] = { 10, 5, 32, 693 },
			["Nebuboom|nazgrim"] = { 9, 5, 82, 706 },
			["Atreyuz|galakras"] = { 7, 4, 22, 712 },
			["Dankenbrew|lei-shen"] = { 7, 4, 22, 713 },
			["Champlock|raden"] = { 6, 3, 7, 715 },
			["Gigasimpx|pagle"] = { 6, 2, 33, 692 },
			["Atiko|galakras"] = { 4, 1, 30, 670 },
			["Dankenshroom|lei-shen"] = { 4, 1, 45, 677 },
			["Hybridz|galakras"] = { 2, 2, -13, 346 },
			["Iimahyadiloh|pagle"] = { 0, 2, 0, 663 },
			["Levai|pagle"] = { 1, 1, 17, 404 },
			["Datittycuz|galakras"] = { 0, 1, -14, 35 },
			["Lukesmash|raden"] = { 1, 0, 4, 446 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 452 },
			["Soyinfelíz|raden"] = { 0, 1, -10, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 43, -38, 783 },
			["Dèèdaniels|lei-shen"] = { 26, 23, 59, 718 },
			["Zurrago|pagle"] = { 15, 31, -2, 616 },
			["Alenaa|raden"] = { 21, 21, 891, 677 },
			["Guttaww|raden"] = { 19, 10, 69, 908 },
			["Lunchmeat|nazgrim"] = { 8, 21, 24, 886 },
			["Atreyuz|galakras"] = { 15, 12, 33, 712 },
			["Dankenbrew|lei-shen"] = { 15, 12, 32, 713 },
			["Äñtòñçhígûrh|raden"] = { 23, 0, 80, 1150 },
			["Nebuboom|nazgrim"] = { 11, 12, 65, 706 },
			["Virtuoso|raden"] = { 23, 0, 80, 1150 },
			["Gigawimpx|raden"] = { 15, 6, 95, 1015 },
			["Thebteam|pagle"] = { 16, 5, 203, 953 },
			["Djswaglordz|raden"] = { 15, 5, 124, 886 },
			["Hybridz|galakras"] = { 8, 10, -55, 346 },
			["Bubblebeach|pagle"] = { 5, 12, -22, 943 },
			["Statticmw|arugal-au"] = { 10, 5, 32, 693 },
			["Tharealnerds|pagle"] = { 6, 8, 22, 1021 },
			["Saintjuan|raden"] = { 5, 7, -10, 940 },
			["Atiko|galakras"] = { 7, 3, 46, 670 },
			["Questopresto|nazgrim"] = { 4, 6, -21, 886 },
			["Bullshööt|galakras"] = { 1, 8, -48, 1166 },
			["Champlock|raden"] = { 6, 3, 7, 715 },
			["Daddypompum|raden"] = { 8, 1, 52, 864 },
			["Dat|raden"] = { 4, 5, 30, 769 },
			["Mistortea|pagle"] = { 4, 5, 22, 772 },
			["Nebupeach|nazgrim"] = { 5, 4, 22, 910 },
			["Spongeboby|pagle"] = { 8, 1, 40, 862 },
			["Cconsequence|raden"] = { 8, 0, 45, 1317 },
			["Gigasimpx|pagle"] = { 6, 2, 33, 692 },
			["Inmate|galakras"] = { 8, 0, 56, 1246 },
			["Jimmyjunya|raden"] = { 4, 4, 3, 902 },
			["Kazakuz|raden"] = { 3, 5, -13, 944 },
			["Likez|pagle"] = { 3, 5, 28, 1021 },
			["Prettigood|raden"] = { 4, 4, 11, 903 },
			["Thaviks|raden"] = { 1, 7, -82, 984 },
			["Trapfiendx|raden"] = { 4, 4, 1, 886 },
			["Dankendwarf|pagle"] = { 4, 3, 36, 794 },
			["Doorsil|galakras"] = { 3, 4, -6, 824 },
			["Mikaylaa|raden"] = { 3, 4, 1, 1034 },
			["Mmoöppmmægee|raden"] = { 5, 2, -8, 920 },
			["Palalazy|pagle"] = { 1, 6, -28, 855 },
			["Reggodan|pagle"] = { 1, 6, -13, 773 },
			["Xatica|pagle"] = { 3, 4, 11, 1033 },
			["Lavablob|pagle"] = { 4, 2, 48, 886 },
			["Miichael|pagle"] = { 3, 3, 1, 1066 },
			["Murica|lei-shen"] = { 3, 3, 52, 942 },
			["Mwgødx|raden"] = { 3, 3, 0, 878 },
			["Soyinfelíz|raden"] = { 3, 3, -15, 706 },
			["Zheani|raden"] = { 4, 2, 14, 896 },
			["Dankenshroom|lei-shen"] = { 4, 1, 45, 677 },
			["Iightz|raden"] = { 2, 3, -27, 941 },
			["Lockinfuhnga|galakras"] = { 3, 2, 27, 870 },
			["Meatballgun|lei-shen"] = { 3, 2, 46, 896 },
			["Nuzzles|raden"] = { 2, 3, 3, 886 },
			["Sadarade|raden"] = { 2, 3, 2, 886 },
			["Teatable|raden"] = { 5, 0, 8, 797 },
			["Volcoom|pagle"] = { 1, 4, -5, 1070 },
			["Whitewedding|raden"] = { 4, 1, 86, 831 },
			["Arcticmunchy|grobbulus"] = { 1, 3, 21, 886 },
			["Segiya|grobbulus"] = { 1, 3, 21, 886 },
			["Chotter|pagle"] = { 0, 3, 0, 903 },
			["Artlight|nazgrim"] = { 0, 2, -19, 1329 },
			["Iimahyadiloh|pagle"] = { 0, 2, 0, 663 },
			["Levai|pagle"] = { 1, 1, 17, 404 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 1426 },
			["Savvy|immerseus"] = { 0, 2, -25, 1246 },
			["Scarykitty|raden"] = { 2, 0, 14, 831 },
			["Tochinoshin|galakras"] = { 0, 2, -10, 1142 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 1346 },
			["Acx|raden"] = { 1, 0, 3, 1031 },
			["Åuditore|raden"] = { 0, 1, -15, 831 },
			["Datittycuz|galakras"] = { 0, 1, -14, 35 },
			["Lukesmash|raden"] = { 1, 0, 4, 446 },
			["Meatbolt|raden"] = { 1, 0, 10, 1036 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 1342 },
			["Piratepete|raden"] = { 0, 1, -14, 837 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 452 },
			["Selfplay|raden"] = { 1, 0, 4, 1031 },
			["Someidiot|raden"] = { 0, 1, -6, 801 },
			["Sponsorz|raden"] = { 1, 0, 10, 886 },
		},
	},
}

