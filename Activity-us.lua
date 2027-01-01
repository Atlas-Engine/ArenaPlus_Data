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
	built = 1798761586,
	builtText = "2026-12-31 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 8, 10, -55, 32 },
			["Atiko|galakras"] = { 3, 2, -11, 24 },
			["Dankenshroom|lei-shen"] = { 3, 2, -2, 24 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 13, 10, -19, 32 },
			["Atreyuz|galakras"] = { 7, 1, 29, 74 },
			["Dankenbrew|lei-shen"] = { 7, 1, 29, 74 },
			["Geebroni|pagle"] = { 1, 5, -16, 166 },
			["Atiko|galakras"] = { 3, 2, -11, 24 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 166 },
			["Dankenshroom|lei-shen"] = { 3, 2, -2, 24 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 166 },
			["Albomane|pagle"] = { 0, 4, 0, 77 },
			["Volcoom|pagle"] = { 0, 2, -11, 138 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 13, 10, -19, 32 },
			["Atreyuz|galakras"] = { 7, 1, 29, 74 },
			["Dankenbrew|lei-shen"] = { 7, 1, 29, 74 },
			["Geebroni|pagle"] = { 1, 5, -16, 166 },
			["Atiko|galakras"] = { 3, 2, -11, 24 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 166 },
			["Dankenshroom|lei-shen"] = { 3, 2, -2, 24 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 166 },
			["Albomane|pagle"] = { 0, 4, 0, 77 },
			["Volcoom|pagle"] = { 0, 2, -11, 138 },
			["Datittycuz|galakras"] = { 0, 1, -14, 215 },
			["Esad|immerseus"] = { 0, 1, -7, 180 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Saintarmor|pagle"] = { 13, 10, -19, 32 },
			["Atreyuz|galakras"] = { 7, 1, 29, 74 },
			["Dankenbrew|lei-shen"] = { 7, 1, 29, 74 },
			["Geebroni|pagle"] = { 1, 5, -16, 166 },
			["Atiko|galakras"] = { 3, 2, -11, 24 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 166 },
			["Dankenshroom|lei-shen"] = { 3, 2, -2, 24 },
			["Lunchmeat|nazgrim"] = { 5, 0, 44, 166 },
			["Albomane|pagle"] = { 0, 4, 0, 77 },
			["Hybridz|galakras"] = { 1, 1, 4, 526 },
			["Levai|pagle"] = { 1, 1, 17, 584 },
			["Volcoom|pagle"] = { 0, 2, -11, 138 },
			["Datittycuz|galakras"] = { 0, 1, -14, 215 },
			["Esad|immerseus"] = { 0, 1, -7, 180 },
			["Lukesmash|raden"] = { 1, 0, 4, 626 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 632 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 43, -38, 963 },
			["Dèèdaniels|lei-shen"] = { 26, 23, 59, 898 },
			["Zurrago|pagle"] = { 15, 31, -2, 796 },
			["Alenaa|raden"] = { 21, 21, 891, 857 },
			["Atreyuz|galakras"] = { 22, 13, 62, 74 },
			["Dankenbrew|lei-shen"] = { 22, 13, 61, 74 },
			["Lunchmeat|nazgrim"] = { 13, 21, 68, 166 },
			["Guttaww|raden"] = { 19, 10, 69, 1088 },
			["Äñtòñçhígûrh|raden"] = { 23, 0, 80, 1330 },
			["Nebuboom|nazgrim"] = { 11, 12, 65, 886 },
			["Saintarmor|pagle"] = { 13, 10, -19, 32 },
			["Virtuoso|raden"] = { 23, 0, 80, 1330 },
			["Gigawimpx|raden"] = { 15, 6, 95, 1195 },
			["Thebteam|pagle"] = { 16, 5, 203, 1133 },
			["Djswaglordz|raden"] = { 15, 5, 124, 1066 },
			["Hybridz|galakras"] = { 8, 10, -55, 526 },
			["Bubblebeach|pagle"] = { 5, 12, -22, 1123 },
			["Atiko|galakras"] = { 10, 5, 35, 24 },
			["Statticmw|arugal-au"] = { 10, 5, 32, 873 },
			["Tharealnerds|pagle"] = { 6, 8, 22, 1201 },
			["Saintjuan|raden"] = { 5, 7, -10, 1120 },
			["Dankenshroom|lei-shen"] = { 7, 3, 43, 24 },
			["Questopresto|nazgrim"] = { 4, 6, -21, 1066 },
			["Bullshööt|galakras"] = { 1, 8, -48, 1346 },
			["Champlock|raden"] = { 6, 3, 7, 895 },
			["Daddypompum|raden"] = { 8, 1, 52, 1044 },
			["Dat|raden"] = { 4, 5, 30, 949 },
			["Mistortea|pagle"] = { 4, 5, 22, 952 },
			["Nebupeach|nazgrim"] = { 5, 4, 22, 1090 },
			["Spongeboby|pagle"] = { 8, 1, 40, 1042 },
			["Gigasimpx|pagle"] = { 6, 2, 33, 872 },
			["Jimmyjunya|raden"] = { 4, 4, 3, 1082 },
			["Kazakuz|raden"] = { 3, 5, -13, 1124 },
			["Likez|pagle"] = { 3, 5, 28, 1201 },
			["Prettigood|raden"] = { 4, 4, 11, 1083 },
			["Thaviks|raden"] = { 1, 7, -82, 1164 },
			["Trapfiendx|raden"] = { 4, 4, 1, 1066 },
			["Dankendwarf|pagle"] = { 4, 3, 36, 974 },
			["Doorsil|galakras"] = { 3, 4, -6, 1004 },
			["Mikaylaa|raden"] = { 3, 4, 1, 1214 },
			["Mmoöppmmægee|raden"] = { 5, 2, -8, 1100 },
			["Palalazy|pagle"] = { 1, 6, -28, 1035 },
			["Reggodan|pagle"] = { 1, 6, -13, 953 },
			["Volcoom|pagle"] = { 1, 6, -16, 138 },
			["Xatica|pagle"] = { 3, 4, 11, 1213 },
			["Geebroni|pagle"] = { 1, 5, -16, 166 },
			["Inmate|galakras"] = { 6, 0, 39, 1426 },
			["Lavablob|pagle"] = { 4, 2, 48, 1066 },
			["Miichael|pagle"] = { 3, 3, 1, 1246 },
			["Murica|lei-shen"] = { 3, 3, 52, 1122 },
			["Mwgødx|raden"] = { 3, 3, 0, 1058 },
			["Soyinfelíz|raden"] = { 3, 3, -15, 886 },
			["Zheani|raden"] = { 4, 2, 14, 1076 },
			["Coloredgreen|immerseus"] = { 1, 4, -24, 166 },
			["Iightz|raden"] = { 2, 3, -27, 1121 },
			["Lockinfuhnga|galakras"] = { 3, 2, 27, 1050 },
			["Meatballgun|lei-shen"] = { 3, 2, 46, 1076 },
			["Nuzzles|raden"] = { 2, 3, 3, 1066 },
			["Sadarade|raden"] = { 2, 3, 2, 1066 },
			["Teatable|raden"] = { 5, 0, 8, 977 },
			["Whitewedding|raden"] = { 4, 1, 86, 1011 },
			["Albomane|pagle"] = { 0, 4, 0, 77 },
			["Arcticmunchy|grobbulus"] = { 1, 3, 21, 1066 },
			["Segiya|grobbulus"] = { 1, 3, 21, 1066 },
			["Chotter|pagle"] = { 0, 3, 0, 1083 },
			["Iimahyadiloh|pagle"] = { 0, 2, 0, 843 },
			["Levai|pagle"] = { 1, 1, 17, 584 },
			["Savvy|immerseus"] = { 0, 2, -25, 1426 },
			["Scarykitty|raden"] = { 2, 0, 14, 1011 },
			["Tochinoshin|galakras"] = { 0, 2, -10, 1322 },
			["Acx|raden"] = { 1, 0, 3, 1211 },
			["Åuditore|raden"] = { 0, 1, -15, 1011 },
			["Datittycuz|galakras"] = { 0, 1, -14, 215 },
			["Esad|immerseus"] = { 0, 1, -7, 180 },
			["Lukesmash|raden"] = { 1, 0, 4, 626 },
			["Meatbolt|raden"] = { 1, 0, 10, 1215 },
			["Piratepete|raden"] = { 0, 1, -14, 1017 },
			["Porkchopx|nazgrim"] = { 1, 0, 4, 632 },
			["Selfplay|raden"] = { 1, 0, 4, 1211 },
			["Someidiot|raden"] = { 0, 1, -6, 981 },
			["Sponsorz|raden"] = { 1, 0, 10, 1066 },
		},
	},
}

