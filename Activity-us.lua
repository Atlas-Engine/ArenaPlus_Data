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
	built = 1798833588,
	builtText = "2027-01-01 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Feeldarkness|pagle"] = { 8, 1, 81, 22 },
			["Hojosatoru|raden"] = { 8, 1, 142, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Feeldarkness|pagle"] = { 8, 1, 81, 22 },
			["Hojosatoru|raden"] = { 8, 1, 142, 22 },
			["Lunchmeat|nazgrim"] = { 0, 5, -15, 106 },
			["Coloredgreen|immerseus"] = { 0, 2, -19, 90 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 3, 18, -49, 242 },
			["Lunchmeat|nazgrim"] = { 2, 18, -54, 106 },
			["Lukesmash|raden"] = { 15, 1, 39, 208 },
			["Porkchopx|nazgrim"] = { 15, 1, 36, 212 },
			["Feeldarkness|pagle"] = { 8, 1, 81, 22 },
			["Hojosatoru|raden"] = { 8, 1, 142, 22 },
			["Heidrichs|pagle"] = { 2, 6, -11, 346 },
			["Crapes|pagle"] = { 4, 1, 85, 286 },
			["Mistafistuh|pagle"] = { 4, 1, 46, 286 },
			["Hybridz|galakras"] = { 2, 1, 0, 286 },
			["Møonxz|raden"] = { 2, 1, 2, 286 },
			["Coloredgreen|immerseus"] = { 0, 2, -19, 90 },
			["Pzychoze|lei-shen"] = { 1, 1, 3, 286 },
			["Bouddha|raden"] = { 1, 0, 7, 286 },
			["Reggodan|pagle"] = { 1, 0, 19, 286 },
			["Stitchesx|galakras"] = { 1, 0, 5, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 11, 31, -3, 242 },
			["Atiko|galakras"] = { 8, 13, 9, 646 },
			["Lunchmeat|nazgrim"] = { 2, 18, -54, 106 },
			["Lukesmash|raden"] = { 15, 1, 39, 208 },
			["Porkchopx|nazgrim"] = { 15, 1, 36, 212 },
			["Heidrichs|pagle"] = { 6, 8, 21, 346 },
			["Feeldarkness|pagle"] = { 8, 1, 81, 22 },
			["Hojosatoru|raden"] = { 8, 1, 142, 22 },
			["Teatable|raden"] = { 8, 0, 8, 646 },
			["Bagelcave|nazgrim"] = { 5, 2, 3, 655 },
			["Longkidneygg|pagle"] = { 4, 2, 80, 648 },
			["Chotter|pagle"] = { 0, 5, -5, 538 },
			["Crapes|pagle"] = { 4, 1, 85, 286 },
			["Hybridz|galakras"] = { 3, 2, -11, 286 },
			["Mistafistuh|pagle"] = { 4, 1, 46, 286 },
			["Pzychoze|lei-shen"] = { 2, 2, 2, 286 },
			["Møonxz|raden"] = { 2, 1, 2, 286 },
			["Stitchesx|galakras"] = { 3, 0, 11, 286 },
			["Bouddha|raden"] = { 2, 0, 12, 286 },
			["Coloredgreen|immerseus"] = { 0, 2, -19, 90 },
			["Inmate|galakras"] = { 2, 0, 9, 466 },
			["Forbes|pagle"] = { 1, 0, 5, 686 },
			["Reggodan|pagle"] = { 1, 0, 19, 286 },
			["Sekhmethy|pagle"] = { 0, 1, 0, 466 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Lunchmeat|nazgrim"] = { 21, 36, -20, 106 },
			["Zuragoo|pagle"] = { 18, 39, 73, 242 },
			["Atiko|galakras"] = { 13, 21, -47, 646 },
			["Atreyuz|galakras"] = { 23, 10, 66, 863 },
			["Dankenbrew|lei-shen"] = { 23, 10, 65, 863 },
			["Saintarmor|pagle"] = { 13, 10, -19, 1232 },
			["Heidrichs|pagle"] = { 9, 11, 23, 346 },
			["Feeldarkness|pagle"] = { 10, 7, 58, 22 },
			["Lukesmash|raden"] = { 15, 1, 39, 208 },
			["Porkchopx|nazgrim"] = { 15, 1, 36, 212 },
			["Volcoom|pagle"] = { 2, 14, -59, 1186 },
			["Drogon|immerseus"] = { 10, 5, 81, 1173 },
			["Tharealnerds|pagle"] = { 10, 5, 69, 1170 },
			["Chotter|pagle"] = { 0, 14, -10, 538 },
			["Coloredgreen|immerseus"] = { 6, 7, -1, 90 },
			["Dankenshroom|lei-shen"] = { 5, 8, -32, 812 },
			["Statticmw|arugal-au"] = { 6, 7, -18, 781 },
			["Geebroni|pagle"] = { 6, 6, 42, 1186 },
			["Teatable|raden"] = { 12, 0, 17, 646 },
			["Dominis|lei-shen"] = { 8, 3, 25, 867 },
			["Guttaww|raden"] = { 8, 3, 11, 860 },
			["Daburghcuz|pagle"] = { 4, 6, -48, 826 },
			["Creamx|raden"] = { 8, 1, 52, 1014 },
			["Hojosatoru|raden"] = { 8, 1, 142, 22 },
			["Juicedaddy|pagle"] = { 8, 1, 44, 1014 },
			["Liusu|pagle"] = { 3, 6, -48, 870 },
			["Kiluminati|pagle"] = { 7, 1, 37, 814 },
			["Bagelcave|nazgrim"] = { 5, 2, 3, 655 },
			["Fingerplay|galakras"] = { 4, 3, 33, 831 },
			["Jimmyjunya|raden"] = { 7, 0, 14, 1111 },
			["Lonestarx|raden"] = { 6, 1, 46, 786 },
			["Prettigood|raden"] = { 7, 0, 16, 1108 },
			["Reggodan|pagle"] = { 1, 6, -1, 286 },
			["Sadarade|raden"] = { 6, 1, 18, 755 },
			["Bigdkslams|raden"] = { 3, 3, -7, 889 },
			["Iimahyadiloh|pagle"] = { 0, 6, -31, 826 },
			["Jäeger|raden"] = { 3, 3, 39, 1187 },
			["Longkidneygg|pagle"] = { 4, 2, 80, 648 },
			["Slumpfoo|raden"] = { 3, 3, -7, 889 },
			["Crapes|pagle"] = { 4, 1, 85, 286 },
			["Hybridz|galakras"] = { 3, 2, -11, 286 },
			["Mistafistuh|pagle"] = { 4, 1, 46, 286 },
			["Shìftkey|raden"] = { 1, 4, -29, 812 },
			["Spongethroby|pagle"] = { 1, 4, -62, 817 },
			["Albomane|pagle"] = { 0, 4, 0, 1277 },
			["Dat|raden"] = { 4, 0, 53, 895 },
			["Fíngerplay|galakras"] = { 1, 3, -16, 897 },
			["Gelonad|raden"] = { 3, 1, 13, 954 },
			["Mwk|pagle"] = { 4, 0, 37, 895 },
			["Pzychoze|lei-shen"] = { 2, 2, 2, 286 },
			["Wowamazingcc|raden"] = { 2, 2, -13, 870 },
			["Aisten|galakras"] = { 0, 3, -16, 1034 },
			["Dankshots|lei-shen"] = { 0, 3, -15, 1035 },
			["Fingerplay|raden"] = { 1, 2, 12, 798 },
			["Gogo|raden"] = { 0, 3, -20, 961 },
			["Møonxz|raden"] = { 2, 1, 2, 286 },
			["Stitchesx|galakras"] = { 3, 0, 11, 286 },
			["Zurrago|pagle"] = { 1, 2, 9, 798 },
			["Bouddha|raden"] = { 2, 0, 12, 286 },
			["Fingérplay|galakras"] = { 0, 2, -8, 990 },
			["Inmate|galakras"] = { 2, 0, 9, 466 },
			["Reflex|raden"] = { 1, 1, 11, 937 },
			["Strikebike|pagle"] = { 0, 2, 0, 987 },
			["Datittycuz|galakras"] = { 0, 1, -14, 1415 },
			["Esad|immerseus"] = { 0, 1, -7, 1380 },
			["Forbes|pagle"] = { 1, 0, 5, 686 },
			["Laranja|raden"] = { 0, 1, -13, 793 },
			["Letalor|pagle"] = { 0, 1, -13, 1151 },
			["Malvin|raden"] = { 1, 0, 19, 791 },
			["Miposhká|lei-shen"] = { 0, 1, -9, 904 },
			["Sekhmethy|pagle"] = { 0, 1, 0, 466 },
			["Slumplord|raden"] = { 0, 1, -11, 793 },
		},
	},
}

