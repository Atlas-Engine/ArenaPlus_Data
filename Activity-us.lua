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
	built = 1798754388,
	builtText = "2026-12-31 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Geebroni|pagle"] = { 1, 5, -16, 46 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 46 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 46 },
			["Saintarmor|pagle"] = { 5, 0, 36, 46 },
			["Volcoom|pagle"] = { 0, 2, -11, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Geebroni|pagle"] = { 1, 5, -16, 46 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 46 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 46 },
			["Saintarmor|pagle"] = { 5, 0, 36, 46 },
			["Volcoom|pagle"] = { 0, 2, -11, 18 },
			["Datittycuz|galakras"] = { 0, 1, -14, 95 },
			["Esad|immerseus"] = { 0, 1, -7, 60 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Geebroni|pagle"] = { 1, 5, -16, 46 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 46 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 46 },
			["Saintarmor|pagle"] = { 5, 0, 36, 46 },
			["Volcoom|pagle"] = { 0, 2, -11, 18 },
			["Datittycuz|galakras"] = { 0, 1, -14, 95 },
			["Esad|immerseus"] = { 0, 1, -7, 60 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Geebroni|pagle"] = { 1, 5, -16, 46 },
			["Zurrago|pagle"] = { 2, 4, -5, 676 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 46 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 46 },
			["Saintarmor|pagle"] = { 5, 0, 36, 46 },
			["Hybridz|galakras"] = { 1, 1, 4, 406 },
			["Levai|pagle"] = { 1, 1, 17, 464 },
			["Volcoom|pagle"] = { 0, 2, -11, 18 },
			["Datittycuz|galakras"] = { 0, 1, -14, 95 },
			["Esad|immerseus"] = { 0, 1, -7, 60 },
			["Lukesmash|raden"] = { 1, 0, 4, 506 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 512 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 43, -38, 843 },
			["Dèèdaniels|lei-shen"] = { 26, 23, 59, 778 },
			["Zurrago|pagle"] = { 15, 31, -2, 676 },
			["Alenaa|raden"] = { 21, 21, 891, 737 },
			["Lunchmeat|nazgrim"] = { 13, 21, 68, 46 },
			["Guttaww|raden"] = { 19, 10, 69, 968 },
			["Atreyuz|galakras"] = { 15, 12, 33, 772 },
			["Dankenbrew|lei-shen"] = { 15, 12, 32, 773 },
			["Äñtòñçhígûrh|raden"] = { 23, 0, 80, 1210 },
			["Nebuboom|nazgrim"] = { 11, 12, 65, 766 },
			["Virtuoso|raden"] = { 23, 0, 80, 1210 },
			["Gigawimpx|raden"] = { 15, 6, 95, 1075 },
			["Thebteam|pagle"] = { 16, 5, 203, 1013 },
			["Djswaglordz|raden"] = { 15, 5, 124, 946 },
			["Hybridz|galakras"] = { 8, 10, -55, 406 },
			["Bubblebeach|pagle"] = { 5, 12, -22, 1003 },
			["Statticmw|arugal-au"] = { 10, 5, 32, 753 },
			["Tharealnerds|pagle"] = { 6, 8, 22, 1081 },
			["Saintjuan|raden"] = { 5, 7, -10, 1000 },
			["Atiko|galakras"] = { 7, 3, 46, 730 },
			["Questopresto|nazgrim"] = { 4, 6, -21, 946 },
			["Bullshööt|galakras"] = { 1, 8, -48, 1226 },
			["Champlock|raden"] = { 6, 3, 7, 775 },
			["Daddypompum|raden"] = { 8, 1, 52, 924 },
			["Dat|raden"] = { 4, 5, 30, 829 },
			["Mistortea|pagle"] = { 4, 5, 22, 832 },
			["Nebupeach|nazgrim"] = { 5, 4, 22, 970 },
			["Spongeboby|pagle"] = { 8, 1, 40, 922 },
			["Gigasimpx|pagle"] = { 6, 2, 33, 752 },
			["Jimmyjunya|raden"] = { 4, 4, 3, 962 },
			["Kazakuz|raden"] = { 3, 5, -13, 1004 },
			["Likez|pagle"] = { 3, 5, 28, 1081 },
			["Prettigood|raden"] = { 4, 4, 11, 963 },
			["Thaviks|raden"] = { 1, 7, -82, 1044 },
			["Trapfiendx|raden"] = { 4, 4, 1, 946 },
			["Dankendwarf|pagle"] = { 4, 3, 36, 854 },
			["Doorsil|galakras"] = { 3, 4, -6, 884 },
			["Mikaylaa|raden"] = { 3, 4, 1, 1094 },
			["Mmoöppmmægee|raden"] = { 5, 2, -8, 980 },
			["Palalazy|pagle"] = { 1, 6, -28, 915 },
			["Reggodan|pagle"] = { 1, 6, -13, 833 },
			["Volcoom|pagle"] = { 1, 6, -16, 18 },
			["Xatica|pagle"] = { 3, 4, 11, 1093 },
			["Cconsequence|raden"] = { 6, 0, 32, 1377 },
			["Geebroni|pagle"] = { 1, 5, -16, 46 },
			["Inmate|galakras"] = { 6, 0, 39, 1306 },
			["Lavablob|pagle"] = { 4, 2, 48, 946 },
			["Miichael|pagle"] = { 3, 3, 1, 1126 },
			["Murica|lei-shen"] = { 3, 3, 52, 1002 },
			["Mwgødx|raden"] = { 3, 3, 0, 938 },
			["Soyinfelíz|raden"] = { 3, 3, -15, 766 },
			["Zheani|raden"] = { 4, 2, 14, 956 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 46 },
			["Dankenshroom|lei-shen"] = { 4, 1, 45, 737 },
			["Iightz|raden"] = { 2, 3, -27, 1001 },
			["Lockinfuhnga|galakras"] = { 3, 2, 27, 930 },
			["Meatballgun|lei-shen"] = { 3, 2, 46, 956 },
			["Nuzzles|raden"] = { 2, 3, 3, 946 },
			["Sadarade|raden"] = { 2, 3, 2, 946 },
			["Saintarmor|pagle"] = { 5, 0, 36, 46 },
			["Teatable|raden"] = { 5, 0, 8, 857 },
			["Whitewedding|raden"] = { 4, 1, 86, 891 },
			["Arcticmunchy|grobbulus"] = { 1, 3, 21, 946 },
			["Segiya|grobbulus"] = { 1, 3, 21, 946 },
			["Chotter|pagle"] = { 0, 3, 0, 963 },
			["Artlight|nazgrim"] = { 0, 2, -19, 1389 },
			["Iimahyadiloh|pagle"] = { 0, 2, 0, 723 },
			["Levai|pagle"] = { 1, 1, 17, 464 },
			["Savvy|immerseus"] = { 0, 2, -25, 1306 },
			["Scarykitty|raden"] = { 2, 0, 14, 891 },
			["Tochinoshin|galakras"] = { 0, 2, -10, 1202 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 1406 },
			["Acx|raden"] = { 1, 0, 3, 1091 },
			["Åuditore|raden"] = { 0, 1, -15, 891 },
			["Datittycuz|galakras"] = { 0, 1, -14, 95 },
			["Esad|immerseus"] = { 0, 1, -7, 60 },
			["Lukesmash|raden"] = { 1, 0, 4, 506 },
			["Meatbolt|raden"] = { 1, 0, 10, 1096 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 1402 },
			["Piratepete|raden"] = { 0, 1, -14, 897 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 512 },
			["Selfplay|raden"] = { 1, 0, 4, 1091 },
			["Someidiot|raden"] = { 0, 1, -6, 861 },
			["Sponsorz|raden"] = { 1, 0, 10, 946 },
		},
	},
}

