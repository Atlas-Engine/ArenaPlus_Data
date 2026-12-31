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
	built = 1798757987,
	builtText = "2026-12-31 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 7, 1, 29, 14 },
			["Dankenbrew|lei-shen"] = { 7, 1, 29, 14 },
			["Albomane|pagle"] = { 0, 4, 0, 17 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 7, 1, 29, 14 },
			["Dankenbrew|lei-shen"] = { 7, 1, 29, 14 },
			["Geebroni|pagle"] = { 1, 5, -16, 106 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 106 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 106 },
			["Saintarmor|pagle"] = { 5, 0, 36, 106 },
			["Albomane|pagle"] = { 0, 4, 0, 17 },
			["Volcoom|pagle"] = { 0, 2, -11, 78 },
			["Datittycuz|galakras"] = { 0, 1, -14, 155 },
			["Esad|immerseus"] = { 0, 1, -7, 120 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 7, 1, 29, 14 },
			["Dankenbrew|lei-shen"] = { 7, 1, 29, 14 },
			["Geebroni|pagle"] = { 1, 5, -16, 106 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 106 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 106 },
			["Saintarmor|pagle"] = { 5, 0, 36, 106 },
			["Albomane|pagle"] = { 0, 4, 0, 17 },
			["Volcoom|pagle"] = { 0, 2, -11, 78 },
			["Datittycuz|galakras"] = { 0, 1, -14, 155 },
			["Esad|immerseus"] = { 0, 1, -7, 120 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Atreyuz|galakras"] = { 7, 1, 29, 14 },
			["Dankenbrew|lei-shen"] = { 7, 1, 29, 14 },
			["Geebroni|pagle"] = { 1, 5, -16, 106 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 106 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 106 },
			["Saintarmor|pagle"] = { 5, 0, 36, 106 },
			["Albomane|pagle"] = { 0, 4, 0, 17 },
			["Hybridz|galakras"] = { 1, 1, 4, 466 },
			["Levai|pagle"] = { 1, 1, 17, 524 },
			["Volcoom|pagle"] = { 0, 2, -11, 78 },
			["Datittycuz|galakras"] = { 0, 1, -14, 155 },
			["Esad|immerseus"] = { 0, 1, -7, 120 },
			["Lukesmash|raden"] = { 1, 0, 4, 566 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 572 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 43, -38, 903 },
			["Dèèdaniels|lei-shen"] = { 26, 23, 59, 838 },
			["Zurrago|pagle"] = { 15, 31, -2, 736 },
			["Alenaa|raden"] = { 21, 21, 891, 797 },
			["Atreyuz|galakras"] = { 22, 13, 62, 14 },
			["Dankenbrew|lei-shen"] = { 22, 13, 61, 14 },
			["Lunchmeat|nazgrim"] = { 13, 21, 68, 106 },
			["Guttaww|raden"] = { 19, 10, 69, 1028 },
			["Äñtòñçhígûrh|raden"] = { 23, 0, 80, 1270 },
			["Nebuboom|nazgrim"] = { 11, 12, 65, 826 },
			["Virtuoso|raden"] = { 23, 0, 80, 1270 },
			["Gigawimpx|raden"] = { 15, 6, 95, 1135 },
			["Thebteam|pagle"] = { 16, 5, 203, 1073 },
			["Djswaglordz|raden"] = { 15, 5, 124, 1006 },
			["Hybridz|galakras"] = { 8, 10, -55, 466 },
			["Bubblebeach|pagle"] = { 5, 12, -22, 1063 },
			["Statticmw|arugal-au"] = { 10, 5, 32, 813 },
			["Tharealnerds|pagle"] = { 6, 8, 22, 1141 },
			["Saintjuan|raden"] = { 5, 7, -10, 1060 },
			["Atiko|galakras"] = { 7, 3, 46, 790 },
			["Questopresto|nazgrim"] = { 4, 6, -21, 1006 },
			["Bullshööt|galakras"] = { 1, 8, -48, 1286 },
			["Champlock|raden"] = { 6, 3, 7, 835 },
			["Daddypompum|raden"] = { 8, 1, 52, 984 },
			["Dat|raden"] = { 4, 5, 30, 889 },
			["Mistortea|pagle"] = { 4, 5, 22, 892 },
			["Nebupeach|nazgrim"] = { 5, 4, 22, 1030 },
			["Spongeboby|pagle"] = { 8, 1, 40, 982 },
			["Gigasimpx|pagle"] = { 6, 2, 33, 812 },
			["Jimmyjunya|raden"] = { 4, 4, 3, 1022 },
			["Kazakuz|raden"] = { 3, 5, -13, 1064 },
			["Likez|pagle"] = { 3, 5, 28, 1141 },
			["Prettigood|raden"] = { 4, 4, 11, 1023 },
			["Thaviks|raden"] = { 1, 7, -82, 1104 },
			["Trapfiendx|raden"] = { 4, 4, 1, 1006 },
			["Dankendwarf|pagle"] = { 4, 3, 36, 914 },
			["Doorsil|galakras"] = { 3, 4, -6, 944 },
			["Mikaylaa|raden"] = { 3, 4, 1, 1154 },
			["Mmoöppmmægee|raden"] = { 5, 2, -8, 1040 },
			["Palalazy|pagle"] = { 1, 6, -28, 975 },
			["Reggodan|pagle"] = { 1, 6, -13, 893 },
			["Volcoom|pagle"] = { 1, 6, -16, 78 },
			["Xatica|pagle"] = { 3, 4, 11, 1153 },
			["Cconsequence|raden"] = { 6, 0, 32, 1437 },
			["Geebroni|pagle"] = { 1, 5, -16, 106 },
			["Inmate|galakras"] = { 6, 0, 39, 1366 },
			["Lavablob|pagle"] = { 4, 2, 48, 1006 },
			["Miichael|pagle"] = { 3, 3, 1, 1186 },
			["Murica|lei-shen"] = { 3, 3, 52, 1062 },
			["Mwgødx|raden"] = { 3, 3, 0, 998 },
			["Soyinfelíz|raden"] = { 3, 3, -15, 826 },
			["Zheani|raden"] = { 4, 2, 14, 1016 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 106 },
			["Dankenshroom|lei-shen"] = { 4, 1, 45, 797 },
			["Iightz|raden"] = { 2, 3, -27, 1061 },
			["Lockinfuhnga|galakras"] = { 3, 2, 27, 990 },
			["Meatballgun|lei-shen"] = { 3, 2, 46, 1016 },
			["Nuzzles|raden"] = { 2, 3, 3, 1006 },
			["Sadarade|raden"] = { 2, 3, 2, 1006 },
			["Saintarmor|pagle"] = { 5, 0, 36, 106 },
			["Teatable|raden"] = { 5, 0, 8, 917 },
			["Whitewedding|raden"] = { 4, 1, 86, 951 },
			["Albomane|pagle"] = { 0, 4, 0, 17 },
			["Arcticmunchy|grobbulus"] = { 1, 3, 21, 1006 },
			["Segiya|grobbulus"] = { 1, 3, 21, 1006 },
			["Chotter|pagle"] = { 0, 3, 0, 1023 },
			["Iimahyadiloh|pagle"] = { 0, 2, 0, 783 },
			["Levai|pagle"] = { 1, 1, 17, 524 },
			["Savvy|immerseus"] = { 0, 2, -25, 1366 },
			["Scarykitty|raden"] = { 2, 0, 14, 951 },
			["Tochinoshin|galakras"] = { 0, 2, -10, 1262 },
			["Acx|raden"] = { 1, 0, 3, 1151 },
			["Åuditore|raden"] = { 0, 1, -15, 951 },
			["Datittycuz|galakras"] = { 0, 1, -14, 155 },
			["Esad|immerseus"] = { 0, 1, -7, 120 },
			["Lukesmash|raden"] = { 1, 0, 4, 566 },
			["Meatbolt|raden"] = { 1, 0, 10, 1155 },
			["Piratepete|raden"] = { 0, 1, -14, 957 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 572 },
			["Selfplay|raden"] = { 1, 0, 4, 1151 },
			["Someidiot|raden"] = { 0, 1, -6, 921 },
			["Sponsorz|raden"] = { 1, 0, 10, 1006 },
		},
	},
}

