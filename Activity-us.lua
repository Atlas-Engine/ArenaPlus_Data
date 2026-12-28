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
	built = 1798415990,
	builtText = "2026-12-27 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 7, 3, 102, 16 },
			["Dominis|lei-shen"] = { 3, 0, 16, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 9, 5, 116, 16 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 61 },
			["Djsol|pagle"] = { 6, 0, 54, 81 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 81 },
			["Albomane|pagle"] = { 0, 3, 0, 102 },
			["Dominis|lei-shen"] = { 3, 0, 16, 22 },
			["Moneymay|pagle"] = { 0, 3, -33, 102 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 76 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 9, 5, 116, 16 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 61 },
			["Djsol|pagle"] = { 6, 0, 54, 81 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 81 },
			["Albomane|pagle"] = { 0, 3, 0, 102 },
			["Dominis|lei-shen"] = { 3, 0, 16, 22 },
			["Moneymay|pagle"] = { 0, 3, -33, 102 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 76 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 9, 5, 116, 16 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 61 },
			["Djsol|pagle"] = { 6, 0, 54, 81 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 81 },
			["Albomane|pagle"] = { 0, 3, 0, 102 },
			["Dominis|lei-shen"] = { 3, 0, 16, 22 },
			["Moneymay|pagle"] = { 0, 3, -33, 102 },
			["Dat|raden"] = { 1, 1, 16, 712 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 76 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingerplay|galakras"] = { 17, 17, 47, 1004 },
			["Atreyuz|galakras"] = { 16, 12, -2, 810 },
			["Crossottar|pagle"] = { 14, 14, 157, 16 },
			["Dankenbrew|lei-shen"] = { 16, 12, -12, 811 },
			["Dat|raden"] = { 3, 24, -80, 712 },
			["Lukesmash|raden"] = { 16, 11, 61, 1072 },
			["Nebuboom|nazgrim"] = { 3, 24, -75, 720 },
			["Porkchopx|nazgrim"] = { 16, 11, 24, 1071 },
			["Arianagrànde|raden"] = { 10, 14, 7, 1051 },
			["Questopresto|nazgrim"] = { 10, 14, -35, 1051 },
			["Dohrow|pagle"] = { 9, 14, -3, 1068 },
			["Dominis|lei-shen"] = { 18, 5, 127, 22 },
			["Phöoba|pagle"] = { 9, 14, -19, 1070 },
			["Feeldarkness|pagle"] = { 11, 11, 93, 1277 },
			["Statticw|arugal-au"] = { 9, 12, -93, 791 },
			["Guttaww|raden"] = { 15, 5, 239, 778 },
			["Icarryhim|galakras"] = { 12, 8, -4, 901 },
			["Moneymay|pagle"] = { 10, 10, 17, 102 },
			["Naïlo|galakras"] = { 12, 8, 187, 915 },
			["Nøved|pagle"] = { 7, 12, -20, 1128 },
			["Reckology|raden"] = { 9, 9, -64, 1109 },
			["Fingerplay|raden"] = { 4, 11, -42, 1393 },
			["Orcsamabin|pagle"] = { 9, 6, 67, 971 },
			["Brètt|raden"] = { 5, 9, 86, 1328 },
			["Miposhká|lei-shen"] = { 7, 7, 38, 1027 },
			["Totemzz|immerseus"] = { 7, 7, 121, 927 },
			["Fctry|raden"] = { 5, 7, -33, 1088 },
			["Marathonpro|pagle"] = { 7, 5, 89, 801 },
			["Rëyy|raden"] = { 5, 7, -18, 1087 },
			["Saintjuan|raden"] = { 12, 0, 110, 1058 },
			["Shiski|raden"] = { 7, 5, 90, 955 },
			["Windstorm|raden"] = { 12, 0, 89, 1090 },
			["Dankorbs|pagle"] = { 5, 6, 3, 1167 },
			["Fingrplay|raden"] = { 8, 3, 66, 1271 },
			["Gigasimpx|pagle"] = { 5, 6, 33, 1161 },
			["Roach|raden"] = { 7, 4, 38, 1012 },
			["Stattic|arugal-au"] = { 10, 1, 40, 1316 },
			["Ynweaver|nazgrim"] = { 10, 1, 46, 1161 },
			["Nuzzles|raden"] = { 6, 4, 22, 1034 },
			["Sadarade|raden"] = { 6, 4, 15, 1033 },
			["Lapancha|pagle"] = { 7, 2, 42, 1176 },
			["Yitsung|pagle"] = { 0, 9, 0, 1144 },
			["Bagelcave|nazgrim"] = { 4, 4, 7, 1318 },
			["Cconsequence|raden"] = { 1, 6, -44, 790 },
			["Daddypompum|raden"] = { 6, 1, 31, 981 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 61 },
			["Røach|raden"] = { 4, 3, 8, 894 },
			["Xotchita|raden"] = { 4, 3, 57, 892 },
			["Bichsluvsosa|pagle"] = { 3, 3, 2, 917 },
			["Buubookittyf|pagle"] = { 3, 3, 9, 1341 },
			["Crapes|pagle"] = { 1, 5, 20, 1315 },
			["Crepes|pagle"] = { 2, 4, -19, 976 },
			["Djsol|pagle"] = { 6, 0, 54, 81 },
			["Kerm|pagle"] = { 2, 4, -13, 1369 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 81 },
			["Seitanic|pagle"] = { 2, 4, -13, 1369 },
			["Serenitylol|raden"] = { 6, 0, 68, 857 },
			["Tharealnerds|pagle"] = { 1, 5, -40, 1315 },
			["Trapbot|raden"] = { 6, 0, 52, 839 },
			["Daburghcuz|pagle"] = { 2, 3, -13, 1183 },
			["Enhanstow|galakras"] = { 2, 3, 23, 1186 },
			["Mmoöppmmægee|raden"] = { 1, 4, -36, 911 },
			["Xunamated|raden"] = { 1, 4, 22, 1340 },
			["Lukew|pagle"] = { 1, 3, -24, 1342 },
			["Spongebobfan|raden"] = { 1, 3, 17, 1086 },
			["Statt|arugal-au"] = { 1, 3, -31, 824 },
			["Albomane|pagle"] = { 0, 3, 0, 102 },
			["Bobertx|raden"] = { 2, 1, 3, 801 },
			["Forbes|pagle"] = { 3, 0, 24, 1315 },
			["Statticdr|arugal-au"] = { 2, 1, 11, 864 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 76 },
			["Fingérplay|galakras"] = { 0, 2, -12, 1128 },
			["Ggegorg|pagle"] = { 0, 2, -14, 1015 },
			["Juul|raden"] = { 0, 2, -17, 932 },
			["Lichkinng|pagle"] = { 0, 2, -16, 1037 },
			["Maddlexie|pagle"] = { 0, 2, -24, 932 },
			["Mistyxo|raden"] = { 1, 1, -1, 1021 },
			["Nebupeach|nazgrim"] = { 1, 1, 1, 1003 },
			["Hewters|lei-shen"] = { 0, 1, -1, 1161 },
			["Nerdster|pagle"] = { 0, 1, -13, 1266 },
			["Pizzacrap|pagle"] = { 0, 1, -5, 1262 },
			["Sheerwill|pagle"] = { 0, 1, -4, 1315 },
		},
	},
}

