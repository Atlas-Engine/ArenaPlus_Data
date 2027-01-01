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
	built = 1798829986,
	builtText = "2027-01-01 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 0, 5, -15, 46 },
			["Coloredgreen|immerseus"] = { 0, 2, -19, 30 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Lukesmash|raden"] = { 5, 0, 15, 147 },
			["Lunchmeat|nazgrim"] = { 0, 5, -15, 46 },
			["Porkchopx|nazgrim"] = { 5, 0, 15, 152 },
			["Coloredgreen|immerseus"] = { 0, 2, -19, 30 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 3, 18, -49, 182 },
			["Lunchmeat|nazgrim"] = { 2, 18, -54, 46 },
			["Lukesmash|raden"] = { 15, 1, 39, 147 },
			["Porkchopx|nazgrim"] = { 15, 1, 36, 152 },
			["Heidrichs|pagle"] = { 2, 6, -11, 286 },
			["Crapes|pagle"] = { 4, 1, 85, 226 },
			["Mistafistuh|pagle"] = { 4, 1, 46, 226 },
			["Hybridz|galakras"] = { 2, 1, 0, 226 },
			["Møonxz|raden"] = { 2, 1, 2, 226 },
			["Coloredgreen|immerseus"] = { 0, 2, -19, 30 },
			["Pzychoze|lei-shen"] = { 1, 1, 3, 226 },
			["Bouddha|raden"] = { 1, 0, 7, 226 },
			["Reggodan|pagle"] = { 1, 0, 19, 226 },
			["Stitchesx|galakras"] = { 1, 0, 5, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 11, 31, -3, 182 },
			["Atiko|galakras"] = { 8, 13, 9, 586 },
			["Lunchmeat|nazgrim"] = { 2, 18, -54, 46 },
			["Heidrichs|pagle"] = { 6, 10, 6, 286 },
			["Lukesmash|raden"] = { 15, 1, 39, 147 },
			["Porkchopx|nazgrim"] = { 15, 1, 36, 152 },
			["Teatable|raden"] = { 8, 0, 8, 586 },
			["Bagelcave|nazgrim"] = { 5, 2, 3, 595 },
			["Longkidneygg|pagle"] = { 4, 2, 80, 588 },
			["Sadarade|raden"] = { 5, 1, 10, 695 },
			["Chotter|pagle"] = { 0, 5, -5, 478 },
			["Crapes|pagle"] = { 4, 1, 85, 226 },
			["Hybridz|galakras"] = { 3, 2, -11, 226 },
			["Mistafistuh|pagle"] = { 4, 1, 46, 226 },
			["Pzychoze|lei-shen"] = { 2, 2, 2, 226 },
			["Møonxz|raden"] = { 2, 1, 2, 226 },
			["Stitchesx|galakras"] = { 3, 0, 11, 226 },
			["Bouddha|raden"] = { 2, 0, 12, 226 },
			["Coloredgreen|immerseus"] = { 0, 2, -19, 30 },
			["Inmate|galakras"] = { 2, 0, 9, 406 },
			["Forbes|pagle"] = { 1, 0, 5, 626 },
			["Reggodan|pagle"] = { 1, 0, 19, 226 },
			["Sekhmethy|pagle"] = { 0, 1, 0, 406 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 21, 36, -20, 46 },
			["Zuragoo|pagle"] = { 18, 39, 73, 182 },
			["Atiko|galakras"] = { 13, 21, -47, 586 },
			["Atreyuz|galakras"] = { 23, 10, 66, 803 },
			["Dankenbrew|lei-shen"] = { 23, 10, 65, 803 },
			["Saintarmor|pagle"] = { 13, 10, -19, 1172 },
			["Heidrichs|pagle"] = { 9, 11, 23, 286 },
			["Lukesmash|raden"] = { 15, 1, 39, 147 },
			["Porkchopx|nazgrim"] = { 15, 1, 36, 152 },
			["Volcoom|pagle"] = { 2, 14, -59, 1126 },
			["Drogon|immerseus"] = { 10, 5, 81, 1113 },
			["Tharealnerds|pagle"] = { 10, 5, 69, 1110 },
			["Chotter|pagle"] = { 0, 14, -10, 478 },
			["Coloredgreen|immerseus"] = { 6, 7, -1, 30 },
			["Dankenshroom|lei-shen"] = { 5, 8, -32, 752 },
			["Statticmw|arugal-au"] = { 6, 7, -18, 721 },
			["Geebroni|pagle"] = { 6, 6, 42, 1126 },
			["Teatable|raden"] = { 12, 0, 17, 586 },
			["Dominis|lei-shen"] = { 8, 3, 25, 807 },
			["Guttaww|raden"] = { 8, 3, 11, 800 },
			["Daburghcuz|pagle"] = { 4, 6, -48, 766 },
			["Creamx|raden"] = { 8, 1, 52, 954 },
			["Juicedaddy|pagle"] = { 8, 1, 44, 954 },
			["Liusu|pagle"] = { 3, 6, -48, 810 },
			["Feeldarkness|pagle"] = { 2, 6, -23, 1029 },
			["Kiluminati|pagle"] = { 7, 1, 37, 754 },
			["Bagelcave|nazgrim"] = { 5, 2, 3, 595 },
			["Fingerplay|galakras"] = { 4, 3, 33, 771 },
			["Jimmyjunya|raden"] = { 7, 0, 14, 1051 },
			["Lonestarx|raden"] = { 6, 1, 46, 726 },
			["Prettigood|raden"] = { 7, 0, 16, 1048 },
			["Reggodan|pagle"] = { 1, 6, -1, 226 },
			["Sadarade|raden"] = { 6, 1, 18, 695 },
			["Bigdkslams|raden"] = { 3, 3, -7, 829 },
			["Iimahyadiloh|pagle"] = { 0, 6, -31, 766 },
			["Jäeger|raden"] = { 3, 3, 39, 1127 },
			["Longkidneygg|pagle"] = { 4, 2, 80, 588 },
			["Slumpfoo|raden"] = { 3, 3, -7, 829 },
			["Crapes|pagle"] = { 4, 1, 85, 226 },
			["Hybridz|galakras"] = { 3, 2, -11, 226 },
			["Mistafistuh|pagle"] = { 4, 1, 46, 226 },
			["Shìftkey|raden"] = { 1, 4, -29, 752 },
			["Spongethroby|pagle"] = { 1, 4, -62, 757 },
			["Albomane|pagle"] = { 0, 4, 0, 1217 },
			["Dat|raden"] = { 4, 0, 53, 834 },
			["Fíngerplay|galakras"] = { 1, 3, -16, 837 },
			["Gelonad|raden"] = { 3, 1, 13, 894 },
			["Mwk|pagle"] = { 4, 0, 37, 835 },
			["Pzychoze|lei-shen"] = { 2, 2, 2, 226 },
			["Wowamazingcc|raden"] = { 2, 2, -13, 810 },
			["Aisten|galakras"] = { 0, 3, -16, 974 },
			["Dankshots|lei-shen"] = { 0, 3, -15, 975 },
			["Fingerplay|raden"] = { 1, 2, 12, 738 },
			["Gogo|raden"] = { 0, 3, -20, 901 },
			["Møonxz|raden"] = { 2, 1, 2, 226 },
			["Stitchesx|galakras"] = { 3, 0, 11, 226 },
			["Zurrago|pagle"] = { 1, 2, 9, 738 },
			["Bouddha|raden"] = { 2, 0, 12, 226 },
			["Fingérplay|galakras"] = { 0, 2, -8, 930 },
			["Inmate|galakras"] = { 2, 0, 9, 406 },
			["Reflex|raden"] = { 1, 1, 11, 877 },
			["Strikebike|pagle"] = { 0, 2, 0, 927 },
			["Datittycuz|galakras"] = { 0, 1, -14, 1355 },
			["Esad|immerseus"] = { 0, 1, -7, 1320 },
			["Forbes|pagle"] = { 1, 0, 5, 626 },
			["Laranja|raden"] = { 0, 1, -13, 733 },
			["Letalor|pagle"] = { 0, 1, -13, 1091 },
			["Malvin|raden"] = { 1, 0, 19, 731 },
			["Miposhká|lei-shen"] = { 0, 1, -9, 844 },
			["Sekhmethy|pagle"] = { 0, 1, 0, 406 },
			["Slumplord|raden"] = { 0, 1, -11, 733 },
		},
	},
}

