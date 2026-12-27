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
	built = 1798412386,
	builtText = "2026-12-27 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1 },
			["Djsol|pagle"] = { 6, 0, 54, 21 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 21 },
			["Crossottar|pagle"] = { 2, 2, 14, 21 },
			["Albomane|pagle"] = { 0, 3, 0, 42 },
			["Moneymay|pagle"] = { 0, 3, -33, 42 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 16 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1 },
			["Djsol|pagle"] = { 6, 0, 54, 21 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 21 },
			["Crossottar|pagle"] = { 2, 2, 14, 21 },
			["Albomane|pagle"] = { 0, 3, 0, 42 },
			["Moneymay|pagle"] = { 0, 3, -33, 42 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 16 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1 },
			["Djsol|pagle"] = { 6, 0, 54, 21 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 21 },
			["Crossottar|pagle"] = { 2, 2, 14, 21 },
			["Albomane|pagle"] = { 0, 3, 0, 42 },
			["Moneymay|pagle"] = { 0, 3, -33, 42 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 16 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1 },
			["Djsol|pagle"] = { 6, 0, 54, 21 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 21 },
			["Crossottar|pagle"] = { 2, 2, 14, 21 },
			["Albomane|pagle"] = { 0, 3, 0, 42 },
			["Moneymay|pagle"] = { 0, 3, -33, 42 },
			["Dat|raden"] = { 1, 1, 16, 652 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 16 },
			["Nebuboom|nazgrim"] = { 1, 1, 16, 660 },
			["Dominis|lei-shen"] = { 1, 0, 7, 716 },
			["Guttaww|raden"] = { 1, 0, 11, 718 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingerplay|galakras"] = { 17, 17, 47, 944 },
			["Atreyuz|galakras"] = { 16, 12, -2, 750 },
			["Dankenbrew|lei-shen"] = { 16, 12, -12, 751 },
			["Dat|raden"] = { 3, 24, -80, 652 },
			["Lukesmash|raden"] = { 16, 11, 61, 1012 },
			["Nebuboom|nazgrim"] = { 3, 24, -75, 660 },
			["Porkchopx|nazgrim"] = { 16, 11, 24, 1011 },
			["Feeldarkness|pagle"] = { 12, 14, 103, 1217 },
			["Arianagrànde|raden"] = { 10, 14, 7, 991 },
			["Questopresto|nazgrim"] = { 10, 14, -35, 991 },
			["Dohrow|pagle"] = { 9, 14, -3, 1008 },
			["Phöoba|pagle"] = { 9, 14, -19, 1010 },
			["Statticw|arugal-au"] = { 9, 12, -93, 731 },
			["Dominis|lei-shen"] = { 15, 5, 111, 716 },
			["Guttaww|raden"] = { 15, 5, 239, 718 },
			["Icarryhim|galakras"] = { 12, 8, -4, 841 },
			["Moneymay|pagle"] = { 10, 10, 17, 42 },
			["Naïlo|galakras"] = { 12, 8, 187, 855 },
			["Nøved|pagle"] = { 7, 12, -20, 1068 },
			["Crossottar|pagle"] = { 7, 11, 55, 21 },
			["Reckology|raden"] = { 9, 9, -64, 1049 },
			["Fingerplay|raden"] = { 4, 11, -42, 1333 },
			["Orcsamabin|pagle"] = { 9, 6, 67, 911 },
			["Brètt|raden"] = { 5, 9, 86, 1268 },
			["Miposhká|lei-shen"] = { 7, 7, 38, 967 },
			["Totemzz|immerseus"] = { 7, 7, 121, 867 },
			["Fctry|raden"] = { 5, 7, -33, 1028 },
			["Marathonpro|pagle"] = { 7, 5, 89, 741 },
			["Rëyy|raden"] = { 5, 7, -18, 1027 },
			["Saintjuan|raden"] = { 12, 0, 110, 998 },
			["Shiski|raden"] = { 7, 5, 90, 895 },
			["Windstorm|raden"] = { 12, 0, 89, 1030 },
			["Dankorbs|pagle"] = { 5, 6, 3, 1107 },
			["Fingrplay|raden"] = { 8, 3, 66, 1211 },
			["Gigasimpx|pagle"] = { 5, 6, 33, 1101 },
			["Roach|raden"] = { 7, 4, 38, 952 },
			["Stattic|arugal-au"] = { 10, 1, 40, 1256 },
			["Ynweaver|nazgrim"] = { 10, 1, 46, 1101 },
			["Nuzzles|raden"] = { 6, 4, 22, 974 },
			["Sadarade|raden"] = { 6, 4, 15, 973 },
			["Lapancha|pagle"] = { 7, 2, 42, 1116 },
			["Yitsung|pagle"] = { 0, 9, 0, 1084 },
			["Bagelcave|nazgrim"] = { 4, 4, 7, 1258 },
			["Kerm|pagle"] = { 4, 4, 8, 1309 },
			["Seitanic|pagle"] = { 4, 4, 8, 1309 },
			["Cconsequence|raden"] = { 1, 6, -44, 730 },
			["Daddypompum|raden"] = { 6, 1, 31, 921 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 1 },
			["Røach|raden"] = { 4, 3, 8, 834 },
			["Xotchita|raden"] = { 4, 3, 57, 832 },
			["Bichsluvsosa|pagle"] = { 3, 3, 2, 857 },
			["Buubookittyf|pagle"] = { 3, 3, 9, 1281 },
			["Crapes|pagle"] = { 1, 5, 20, 1255 },
			["Crepes|pagle"] = { 2, 4, -19, 916 },
			["Djsol|pagle"] = { 6, 0, 54, 21 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 21 },
			["Serenitylol|raden"] = { 6, 0, 68, 797 },
			["Tharealnerds|pagle"] = { 1, 5, -40, 1255 },
			["Trapbot|raden"] = { 6, 0, 52, 779 },
			["Daburghcuz|pagle"] = { 2, 3, -13, 1123 },
			["Enhanstow|galakras"] = { 2, 3, 23, 1126 },
			["Mmoöppmmægee|raden"] = { 1, 4, -36, 851 },
			["Statt|arugal-au"] = { 2, 3, -28, 764 },
			["Xunamated|raden"] = { 1, 4, 22, 1280 },
			["Lukew|pagle"] = { 1, 3, -24, 1282 },
			["Spongebobfan|raden"] = { 1, 3, 17, 1025 },
			["Albomane|pagle"] = { 0, 3, 0, 42 },
			["Bobertx|raden"] = { 2, 1, 3, 741 },
			["Forbes|pagle"] = { 3, 0, 24, 1255 },
			["Statticdr|arugal-au"] = { 2, 1, 11, 803 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 16 },
			["Fingérplay|galakras"] = { 0, 2, -12, 1068 },
			["Ggegorg|pagle"] = { 0, 2, -14, 955 },
			["Juul|raden"] = { 0, 2, -17, 872 },
			["Lichkinng|pagle"] = { 0, 2, -16, 977 },
			["Maddlexie|pagle"] = { 0, 2, -24, 872 },
			["Mistyxo|raden"] = { 1, 1, -1, 961 },
			["Nebupeach|nazgrim"] = { 1, 1, 1, 943 },
			["Charleez|nazgrim"] = { 0, 1, -9, 1427 },
			["Hewters|lei-shen"] = { 0, 1, -1, 1101 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 1427 },
			["Nerdster|pagle"] = { 0, 1, -13, 1206 },
			["Pizzacrap|pagle"] = { 0, 1, -5, 1202 },
			["Sheerwill|pagle"] = { 0, 1, -4, 1255 },
		},
	},
}

