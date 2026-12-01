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
	built = 1796162417,
	builtText = "2026-12-01 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Pablosanchez|raden"] = { 1, 4, -17, 3 },
			["Alarayia|raden"] = { 4, 0, 36, 27 },
			["Cconsequence|raden"] = { 1, 2, -12, 45 },
			["Rëyy|raden"] = { 3, 0, 17, 45 },
			["Savvy|immerseus"] = { 0, 2, -6, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 13, 0, 75, 95 },
			["Møønzx|galakras"] = { 11, 0, 49, 142 },
			["Firephantom|immerseus"] = { 0, 5, -43, 123 },
			["Pablosanchez|raden"] = { 1, 4, -17, 3 },
			["Alarayia|raden"] = { 4, 0, 36, 27 },
			["Cconsequence|raden"] = { 1, 2, -12, 45 },
			["Rëyy|raden"] = { 3, 0, 17, 45 },
			["Savvy|immerseus"] = { 0, 2, -6, 45 },
			["Poizøønzx|galakras"] = { 1, 0, 1, 135 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 127 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 11, 3, 34, 142 },
			["Nikotina|galakras"] = { 13, 0, 75, 95 },
			["Antartik|lei-shen"] = { 7, 0, 28, 225 },
			["Firephantom|immerseus"] = { 0, 5, -43, 123 },
			["Pablosanchez|raden"] = { 1, 4, -17, 3 },
			["Alarayia|raden"] = { 4, 0, 36, 27 },
			["Cconsequence|raden"] = { 1, 2, -12, 45 },
			["Møonxz|raden"] = { 0, 3, -9, 288 },
			["Rëyy|raden"] = { 3, 0, 17, 45 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 135 },
			["Savvy|immerseus"] = { 0, 2, -6, 45 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 127 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 11, 3, 34, 142 },
			["Nikotina|galakras"] = { 13, 0, 75, 95 },
			["Pisch|arugal-au"] = { 2, 6, -66, 673 },
			["Sifus|pagle"] = { 2, 6, -58, 584 },
			["Antartik|lei-shen"] = { 7, 0, 28, 225 },
			["Firephantom|immerseus"] = { 0, 5, -43, 123 },
			["Pablosanchez|raden"] = { 1, 4, -17, 3 },
			["Alarayia|raden"] = { 4, 0, 36, 27 },
			["Cconsequence|raden"] = { 1, 2, -12, 45 },
			["Møonxz|raden"] = { 0, 3, -9, 288 },
			["Rëyy|raden"] = { 3, 0, 17, 45 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 135 },
			["Savvy|immerseus"] = { 0, 2, -6, 45 },
			["Aalterego|pagle"] = { 0, 1, -13, 405 },
			["Sashastorm|pagle"] = { 1, 0, 22, 405 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 127 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Rëyy|raden"] = { 28, 24, 95, 45 },
			["Fctry|raden"] = { 25, 24, 28, 910 },
			["Äñtòñçhígûrh|raden"] = { 23, 19, -43, 923 },
			["Virtuoso|raden"] = { 23, 19, -43, 927 },
			["Pisch|arugal-au"] = { 12, 23, -165, 673 },
			["Sifus|pagle"] = { 12, 23, -117, 584 },
			["Atreyuz|galakras"] = { 18, 16, 34, 1008 },
			["Dankenbrew|lei-shen"] = { 18, 16, 32, 1009 },
			["Guanyîn|raden"] = { 11, 16, -51, 841 },
			["Radendznuts|raden"] = { 11, 16, -40, 837 },
			["Fingrplay|raden"] = { 6, 18, 115, 858 },
			["Aleves|pagle"] = { 19, 2, 313, 822 },
			["Sponsorx|raden"] = { 13, 8, 594, 1066 },
			["Ecafkcufhi|raden"] = { 8, 12, -41, 1124 },
			["Roach|raden"] = { 8, 12, -42, 1139 },
			["Drzynphd|raden"] = { 16, 3, -32, 1053 },
			["Teatable|raden"] = { 16, 3, -32, 1052 },
			["Champmage|raden"] = { 9, 5, 22, 1067 },
			["Møønzx|galakras"] = { 11, 3, 34, 142 },
			["Sandbunny|pagle"] = { 12, 2, 80, 933 },
			["Tigrexwp|raden"] = { 12, 2, 44, 930 },
			["Fabermors|pagle"] = { 2, 11, -22, 764 },
			["Nikotina|galakras"] = { 13, 0, 75, 95 },
			["Nilio|raden"] = { 4, 9, 14, 858 },
			["Bbqwingz|raden"] = { 4, 7, 17, 944 },
			["Codiplay|pagle"] = { 4, 7, -52, 944 },
			["Echodotx|raden"] = { 5, 6, 22, 1037 },
			["Gelonad|raden"] = { 5, 6, 77, 1037 },
			["Imperïa|pagle"] = { 7, 4, 5, 1145 },
			["Vseraphim|immerseus"] = { 7, 4, 5, 1144 },
			["Dabddaddy|raden"] = { 4, 6, 11, 726 },
			["Møonxz|raden"] = { 3, 7, -7, 288 },
			["Cconsequence|raden"] = { 6, 3, 49, 45 },
			["Apechamp|raden"] = { 4, 4, 24, 1036 },
			["Cnty|pagle"] = { 0, 8, 0, 1124 },
			["Pablosanchez|raden"] = { 3, 5, 0, 3 },
			["Sashastorm|pagle"] = { 1, 7, 7, 405 },
			["Sombodee|pagle"] = { 2, 6, -39, 1187 },
			["Wowamazingcc|raden"] = { 2, 6, -42, 1185 },
			["Antartik|lei-shen"] = { 7, 0, 28, 225 },
			["Drogon|immerseus"] = { 4, 3, 11, 998 },
			["Tamerak|raden"] = { 3, 4, 3, 1167 },
			["Tharealnerds|pagle"] = { 4, 3, 3, 973 },
			["Bamboi|pagle"] = { 2, 4, 3, 1155 },
			["Buckup|pagle"] = { 3, 3, -2, 992 },
			["Hifukface|raden"] = { 3, 3, 4, 992 },
			["Horniaf|pagle"] = { 2, 4, 2, 1155 },
			["Sheerwill|pagle"] = { 3, 3, 18, 776 },
			["Firephantom|immerseus"] = { 0, 5, -43, 123 },
			["Jujubeanz|raden"] = { 4, 1, 21, 918 },
			["Mòónfirebeam|raden"] = { 4, 1, 20, 728 },
			["Alarayia|raden"] = { 4, 0, 36, 27 },
			["Donceno|nazgrim"] = { 0, 4, -36, 1078 },
			["Euspy|raden"] = { 4, 0, 90, 1270 },
			["Igothis|galakras"] = { 0, 4, -36, 944 },
			["Rettek|raden"] = { 0, 4, 0, 1197 },
			["Garnaby|pagle"] = { 1, 2, 0, 1032 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 839 },
			["Nf|raden"] = { 2, 1, 15, 1059 },
			["Saintarmor|pagle"] = { 1, 2, -7, 1022 },
			["Carnilumen|pagle"] = { 0, 2, -6, 1124 },
			["Dorsil|galakras"] = { 1, 1, -8, 889 },
			["Jumpercablez|raden"] = { 0, 2, -27, 1115 },
			["Livingsteak|galakras"] = { 0, 2, -6, 764 },
			["Plumxo|raden"] = { 2, 0, 20, 1234 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 135 },
			["Savvy|immerseus"] = { 0, 2, -6, 45 },
			["Terentino|raden"] = { 2, 0, 36, 1218 },
			["Aalterego|pagle"] = { 0, 1, -13, 405 },
			["Dankorbs|pagle"] = { 0, 1, -15, 1314 },
			["Electabuzz|raden"] = { 1, 0, 8, 1213 },
			["Hifvckface|raden"] = { 1, 0, 7, 1254 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 127 },
			["Wongers|raden"] = { 0, 1, -11, 1036 },
		},
	},
}

