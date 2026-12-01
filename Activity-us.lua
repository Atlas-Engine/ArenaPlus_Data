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
	built = 1796165994,
	builtText = "2026-12-01 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 0, 2, -12, 59 },
			["Ecafkcufhi|raden"] = { 1, 1, 5, 8 },
			["Tigrexwp|raden"] = { 1, 1, -11, 45 },
			["Dunkyb|raden"] = { 1, 0, 8, 26 },
			["Rëyy|raden"] = { 1, 0, 7, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 13, 0, 75, 155 },
			["Cconsequence|raden"] = { 1, 4, -24, 59 },
			["Pablosanchez|raden"] = { 1, 4, -17, 62 },
			["Alarayia|raden"] = { 4, 0, 36, 87 },
			["Rëyy|raden"] = { 4, 0, 24, 39 },
			["Ecafkcufhi|raden"] = { 1, 1, 5, 8 },
			["Savvy|immerseus"] = { 0, 2, -6, 105 },
			["Tigrexwp|raden"] = { 1, 1, -11, 45 },
			["Dunkyb|raden"] = { 1, 0, 8, 26 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Nikotina|galakras"] = { 13, 0, 75, 155 },
			["Møønzx|galakras"] = { 11, 0, 49, 202 },
			["Antartik|lei-shen"] = { 7, 0, 28, 285 },
			["Cconsequence|raden"] = { 1, 4, -24, 59 },
			["Firephantom|immerseus"] = { 0, 5, -43, 183 },
			["Pablosanchez|raden"] = { 1, 4, -17, 62 },
			["Alarayia|raden"] = { 4, 0, 36, 87 },
			["Rëyy|raden"] = { 4, 0, 24, 39 },
			["Møonxz|raden"] = { 0, 3, -9, 348 },
			["Ecafkcufhi|raden"] = { 1, 1, 5, 8 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 195 },
			["Savvy|immerseus"] = { 0, 2, -6, 105 },
			["Tigrexwp|raden"] = { 1, 1, -11, 45 },
			["Dunkyb|raden"] = { 1, 0, 8, 26 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 186 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Møønzx|galakras"] = { 11, 3, 34, 202 },
			["Nikotina|galakras"] = { 13, 0, 75, 155 },
			["Sifus|pagle"] = { 2, 6, -58, 644 },
			["Antartik|lei-shen"] = { 7, 0, 28, 285 },
			["Cconsequence|raden"] = { 1, 4, -24, 59 },
			["Firephantom|immerseus"] = { 0, 5, -43, 183 },
			["Pablosanchez|raden"] = { 1, 4, -17, 62 },
			["Alarayia|raden"] = { 4, 0, 36, 87 },
			["Rëyy|raden"] = { 4, 0, 24, 39 },
			["Møonxz|raden"] = { 0, 3, -9, 348 },
			["Ecafkcufhi|raden"] = { 1, 1, 5, 8 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 195 },
			["Savvy|immerseus"] = { 0, 2, -6, 105 },
			["Tigrexwp|raden"] = { 1, 1, -11, 45 },
			["Aalterego|pagle"] = { 0, 1, -13, 465 },
			["Dunkyb|raden"] = { 1, 0, 8, 26 },
			["Sashastorm|pagle"] = { 1, 0, 22, 465 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 186 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Rëyy|raden"] = { 29, 24, 102, 39 },
			["Fctry|raden"] = { 25, 24, 28, 969 },
			["Äñtòñçhígûrh|raden"] = { 23, 19, -43, 983 },
			["Virtuoso|raden"] = { 23, 19, -43, 986 },
			["Pisch|arugal-au"] = { 12, 23, -165, 733 },
			["Sifus|pagle"] = { 12, 23, -117, 644 },
			["Atreyuz|galakras"] = { 18, 16, 34, 1067 },
			["Dankenbrew|lei-shen"] = { 18, 16, 32, 1068 },
			["Guanyîn|raden"] = { 11, 16, -51, 900 },
			["Radendznuts|raden"] = { 11, 16, -40, 897 },
			["Fingrplay|raden"] = { 6, 18, 115, 918 },
			["Ecafkcufhi|raden"] = { 9, 13, -36, 8 },
			["Aleves|pagle"] = { 19, 2, 313, 882 },
			["Sponsorx|raden"] = { 13, 8, 594, 1126 },
			["Roach|raden"] = { 8, 12, -42, 1199 },
			["Drzynphd|raden"] = { 16, 3, -32, 1112 },
			["Teatable|raden"] = { 16, 3, -32, 1111 },
			["Tigrexwp|raden"] = { 13, 3, 33, 45 },
			["Champmage|raden"] = { 9, 5, 22, 1126 },
			["Møønzx|galakras"] = { 11, 3, 34, 202 },
			["Sandbunny|pagle"] = { 12, 2, 80, 992 },
			["Fabermors|pagle"] = { 2, 11, -22, 824 },
			["Nikotina|galakras"] = { 13, 0, 75, 155 },
			["Nilio|raden"] = { 4, 9, 14, 917 },
			["Bbqwingz|raden"] = { 4, 7, 17, 1004 },
			["Cconsequence|raden"] = { 6, 5, 37, 59 },
			["Codiplay|pagle"] = { 4, 7, -52, 1004 },
			["Echodotx|raden"] = { 5, 6, 22, 1096 },
			["Gelonad|raden"] = { 5, 6, 77, 1097 },
			["Imperïa|pagle"] = { 7, 4, 5, 1205 },
			["Vseraphim|immerseus"] = { 7, 4, 5, 1204 },
			["Dabddaddy|raden"] = { 4, 6, 11, 786 },
			["Møonxz|raden"] = { 3, 7, -7, 348 },
			["Apechamp|raden"] = { 4, 4, 24, 1095 },
			["Cnty|pagle"] = { 0, 8, 0, 1184 },
			["Pablosanchez|raden"] = { 3, 5, 0, 62 },
			["Sashastorm|pagle"] = { 1, 7, 7, 465 },
			["Sombodee|pagle"] = { 2, 6, -39, 1247 },
			["Wowamazingcc|raden"] = { 2, 6, -42, 1245 },
			["Antartik|lei-shen"] = { 7, 0, 28, 285 },
			["Drogon|immerseus"] = { 4, 3, 11, 1058 },
			["Tamerak|raden"] = { 3, 4, 3, 1226 },
			["Tharealnerds|pagle"] = { 4, 3, 3, 1032 },
			["Bamboi|pagle"] = { 2, 4, 3, 1215 },
			["Buckup|pagle"] = { 3, 3, -2, 1052 },
			["Hifukface|raden"] = { 3, 3, 4, 1051 },
			["Horniaf|pagle"] = { 2, 4, 2, 1214 },
			["Sheerwill|pagle"] = { 3, 3, 18, 836 },
			["Firephantom|immerseus"] = { 0, 5, -43, 183 },
			["Jujubeanz|raden"] = { 4, 1, 21, 978 },
			["Mòónfirebeam|raden"] = { 4, 1, 20, 787 },
			["Alarayia|raden"] = { 4, 0, 36, 87 },
			["Donceno|nazgrim"] = { 0, 4, -36, 1138 },
			["Euspy|raden"] = { 4, 0, 90, 1329 },
			["Igothis|galakras"] = { 0, 4, -36, 1004 },
			["Rettek|raden"] = { 0, 4, 0, 1256 },
			["Garnaby|pagle"] = { 1, 2, 0, 1091 },
			["Judaahh|arugal-au"] = { 1, 2, 6, 898 },
			["Nf|raden"] = { 2, 1, 15, 1119 },
			["Saintarmor|pagle"] = { 1, 2, -7, 1081 },
			["Carnilumen|pagle"] = { 0, 2, -6, 1184 },
			["Dorsil|galakras"] = { 1, 1, -8, 949 },
			["Jumpercablez|raden"] = { 0, 2, -27, 1175 },
			["Livingsteak|galakras"] = { 0, 2, -6, 824 },
			["Plumxo|raden"] = { 2, 0, 20, 1294 },
			["Poizøønzx|galakras"] = { 1, 1, -11, 195 },
			["Savvy|immerseus"] = { 0, 2, -6, 105 },
			["Terentino|raden"] = { 2, 0, 36, 1277 },
			["Aalterego|pagle"] = { 0, 1, -13, 465 },
			["Dankorbs|pagle"] = { 0, 1, -15, 1373 },
			["Dunkyb|raden"] = { 1, 0, 8, 26 },
			["Electabuzz|raden"] = { 1, 0, 8, 1272 },
			["Hifvckface|raden"] = { 1, 0, 7, 1314 },
			["Skeletonzx|galakras"] = { 1, 0, 2, 186 },
			["Wongers|raden"] = { 0, 1, -11, 1095 },
		},
	},
}

