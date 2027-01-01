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
	built = 1798837187,
	builtText = "2027-01-01 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Geebroni|pagle"] = { 1, 10, -29, 19 },
			["Coloredgreen|immerseus"] = { 1, 7, -23, 58 },
			["Esad|immerseus"] = { 0, 1, -3, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Geebroni|pagle"] = { 1, 10, -29, 19 },
			["Coloredgreen|immerseus"] = { 1, 9, -42, 58 },
			["Feeldarkness|pagle"] = { 8, 1, 81, 82 },
			["Hojosatoru|raden"] = { 8, 1, 142, 82 },
			["Lunchmeat|nazgrim"] = { 0, 5, -15, 166 },
			["Esad|immerseus"] = { 0, 1, -3, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 3, 18, -49, 302 },
			["Lunchmeat|nazgrim"] = { 2, 18, -54, 166 },
			["Lukesmash|raden"] = { 15, 1, 39, 267 },
			["Porkchopx|nazgrim"] = { 15, 1, 36, 272 },
			["Geebroni|pagle"] = { 1, 10, -29, 19 },
			["Coloredgreen|immerseus"] = { 1, 9, -42, 58 },
			["Feeldarkness|pagle"] = { 8, 1, 81, 82 },
			["Hojosatoru|raden"] = { 8, 1, 142, 82 },
			["Crapes|pagle"] = { 4, 1, 85, 346 },
			["Mistafistuh|pagle"] = { 4, 1, 46, 346 },
			["Hybridz|galakras"] = { 2, 1, 0, 346 },
			["Møonxz|raden"] = { 2, 1, 2, 346 },
			["Pzychoze|lei-shen"] = { 1, 1, 3, 346 },
			["Bouddha|raden"] = { 1, 0, 7, 346 },
			["Esad|immerseus"] = { 0, 1, -3, 18 },
			["Reggodan|pagle"] = { 1, 0, 19, 346 },
			["Stitchesx|galakras"] = { 1, 0, 5, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 11, 31, -3, 302 },
			["Atiko|galakras"] = { 8, 13, 9, 706 },
			["Lunchmeat|nazgrim"] = { 2, 18, -54, 166 },
			["Lukesmash|raden"] = { 15, 1, 39, 267 },
			["Porkchopx|nazgrim"] = { 15, 1, 36, 272 },
			["Heidrichs|pagle"] = { 6, 8, 21, 406 },
			["Geebroni|pagle"] = { 1, 10, -29, 19 },
			["Coloredgreen|immerseus"] = { 1, 9, -42, 58 },
			["Feeldarkness|pagle"] = { 8, 1, 81, 82 },
			["Hojosatoru|raden"] = { 8, 1, 142, 82 },
			["Teatable|raden"] = { 8, 0, 8, 706 },
			["Bagelcave|nazgrim"] = { 5, 2, 3, 715 },
			["Longkidneygg|pagle"] = { 4, 2, 80, 708 },
			["Chotter|pagle"] = { 0, 5, -5, 598 },
			["Crapes|pagle"] = { 4, 1, 85, 346 },
			["Hybridz|galakras"] = { 3, 2, -11, 346 },
			["Mistafistuh|pagle"] = { 4, 1, 46, 346 },
			["Pzychoze|lei-shen"] = { 2, 2, 2, 346 },
			["Møonxz|raden"] = { 2, 1, 2, 346 },
			["Stitchesx|galakras"] = { 3, 0, 11, 346 },
			["Bouddha|raden"] = { 2, 0, 12, 346 },
			["Inmate|galakras"] = { 2, 0, 9, 526 },
			["Esad|immerseus"] = { 0, 1, -3, 18 },
			["Reggodan|pagle"] = { 1, 0, 19, 346 },
			["Sekhmethy|pagle"] = { 0, 1, 0, 526 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 21, 36, -20, 166 },
			["Zuragoo|pagle"] = { 18, 39, 73, 302 },
			["Atiko|galakras"] = { 13, 21, -47, 706 },
			["Atreyuz|galakras"] = { 23, 10, 66, 923 },
			["Dankenbrew|lei-shen"] = { 23, 10, 65, 923 },
			["Geebroni|pagle"] = { 7, 16, 13, 19 },
			["Saintarmor|pagle"] = { 13, 10, -19, 1292 },
			["Coloredgreen|immerseus"] = { 7, 14, -24, 58 },
			["Heidrichs|pagle"] = { 9, 11, 23, 406 },
			["Feeldarkness|pagle"] = { 10, 7, 58, 82 },
			["Lukesmash|raden"] = { 15, 1, 39, 267 },
			["Porkchopx|nazgrim"] = { 15, 1, 36, 272 },
			["Volcoom|pagle"] = { 2, 14, -59, 1246 },
			["Drogon|immerseus"] = { 10, 5, 81, 1233 },
			["Tharealnerds|pagle"] = { 10, 5, 69, 1230 },
			["Chotter|pagle"] = { 0, 14, -10, 598 },
			["Dankenshroom|lei-shen"] = { 5, 8, -32, 872 },
			["Statticmw|arugal-au"] = { 6, 7, -18, 841 },
			["Teatable|raden"] = { 12, 0, 17, 706 },
			["Dominis|lei-shen"] = { 8, 3, 25, 927 },
			["Guttaww|raden"] = { 8, 3, 11, 920 },
			["Daburghcuz|pagle"] = { 4, 6, -48, 886 },
			["Creamx|raden"] = { 8, 1, 52, 1074 },
			["Hojosatoru|raden"] = { 8, 1, 142, 82 },
			["Juicedaddy|pagle"] = { 8, 1, 44, 1074 },
			["Liusu|pagle"] = { 3, 6, -48, 930 },
			["Kiluminati|pagle"] = { 7, 1, 37, 874 },
			["Bagelcave|nazgrim"] = { 5, 2, 3, 715 },
			["Fingerplay|galakras"] = { 4, 3, 33, 891 },
			["Jimmyjunya|raden"] = { 7, 0, 14, 1171 },
			["Lonestarx|raden"] = { 6, 1, 46, 846 },
			["Prettigood|raden"] = { 7, 0, 16, 1168 },
			["Reggodan|pagle"] = { 1, 6, -1, 346 },
			["Sadarade|raden"] = { 6, 1, 18, 815 },
			["Bigdkslams|raden"] = { 3, 3, -7, 949 },
			["Iimahyadiloh|pagle"] = { 0, 6, -31, 886 },
			["Jäeger|raden"] = { 3, 3, 39, 1247 },
			["Longkidneygg|pagle"] = { 4, 2, 80, 708 },
			["Slumpfoo|raden"] = { 3, 3, -7, 949 },
			["Crapes|pagle"] = { 4, 1, 85, 346 },
			["Hybridz|galakras"] = { 3, 2, -11, 346 },
			["Mistafistuh|pagle"] = { 4, 1, 46, 346 },
			["Shìftkey|raden"] = { 1, 4, -29, 872 },
			["Spongethroby|pagle"] = { 1, 4, -62, 877 },
			["Albomane|pagle"] = { 0, 4, 0, 1337 },
			["Dat|raden"] = { 4, 0, 53, 955 },
			["Fíngerplay|galakras"] = { 1, 3, -16, 957 },
			["Gelonad|raden"] = { 3, 1, 13, 1014 },
			["Mwk|pagle"] = { 4, 0, 37, 955 },
			["Pzychoze|lei-shen"] = { 2, 2, 2, 346 },
			["Wowamazingcc|raden"] = { 2, 2, -13, 930 },
			["Aisten|galakras"] = { 0, 3, -16, 1094 },
			["Dankshots|lei-shen"] = { 0, 3, -15, 1095 },
			["Fingerplay|raden"] = { 1, 2, 12, 858 },
			["Gogo|raden"] = { 0, 3, -20, 1021 },
			["Møonxz|raden"] = { 2, 1, 2, 346 },
			["Stitchesx|galakras"] = { 3, 0, 11, 346 },
			["Zurrago|pagle"] = { 1, 2, 9, 858 },
			["Bouddha|raden"] = { 2, 0, 12, 346 },
			["Fingérplay|galakras"] = { 0, 2, -8, 1050 },
			["Inmate|galakras"] = { 2, 0, 9, 526 },
			["Reflex|raden"] = { 1, 1, 11, 997 },
			["Strikebike|pagle"] = { 0, 2, 0, 1047 },
			["Esad|immerseus"] = { 0, 1, -3, 18 },
			["Forbes|pagle"] = { 1, 0, 5, 746 },
			["Laranja|raden"] = { 0, 1, -13, 853 },
			["Letalor|pagle"] = { 0, 1, -13, 1211 },
			["Malvin|raden"] = { 1, 0, 19, 851 },
			["Miposhká|lei-shen"] = { 0, 1, -9, 964 },
			["Sekhmethy|pagle"] = { 0, 1, 0, 526 },
			["Slumplord|raden"] = { 0, 1, -11, 853 },
		},
	},
}

