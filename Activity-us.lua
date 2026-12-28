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
	built = 1798419589,
	builtText = "2026-12-27 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Innoofirgize|raden"] = { 2, 5, -104, 19 },
			["Savvy|immerseus"] = { 1, 3, 18, 18 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 9, 5, 116, 76 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 121 },
			["Innoofirgize|raden"] = { 2, 5, -104, 19 },
			["Djsol|pagle"] = { 6, 0, 54, 141 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 141 },
			["Savvy|immerseus"] = { 1, 3, 18, 18 },
			["Albomane|pagle"] = { 0, 3, 0, 162 },
			["Dominis|lei-shen"] = { 3, 0, 16, 82 },
			["Moneymay|pagle"] = { 0, 3, -33, 162 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 136 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 54 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 9, 5, 116, 76 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 121 },
			["Innoofirgize|raden"] = { 2, 5, -104, 19 },
			["Djsol|pagle"] = { 6, 0, 54, 141 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 141 },
			["Savvy|immerseus"] = { 1, 3, 18, 18 },
			["Albomane|pagle"] = { 0, 3, 0, 162 },
			["Dominis|lei-shen"] = { 3, 0, 16, 82 },
			["Moneymay|pagle"] = { 0, 3, -33, 162 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 136 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 54 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 9, 5, 116, 76 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 121 },
			["Innoofirgize|raden"] = { 2, 5, -104, 19 },
			["Djsol|pagle"] = { 6, 0, 54, 141 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 141 },
			["Savvy|immerseus"] = { 1, 3, 18, 18 },
			["Albomane|pagle"] = { 0, 3, 0, 162 },
			["Dominis|lei-shen"] = { 3, 0, 16, 82 },
			["Moneymay|pagle"] = { 0, 3, -33, 162 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 136 },
			["Statticdr|arugal-au"] = { 1, 1, 5, 54 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingerplay|galakras"] = { 17, 17, 47, 1064 },
			["Atreyuz|galakras"] = { 16, 12, -2, 870 },
			["Crossottar|pagle"] = { 14, 14, 157, 76 },
			["Dankenbrew|lei-shen"] = { 16, 12, -12, 871 },
			["Dat|raden"] = { 3, 24, -80, 772 },
			["Lukesmash|raden"] = { 16, 11, 61, 1132 },
			["Nebuboom|nazgrim"] = { 3, 24, -75, 780 },
			["Porkchopx|nazgrim"] = { 16, 11, 24, 1131 },
			["Arianagrànde|raden"] = { 10, 14, 7, 1111 },
			["Questopresto|nazgrim"] = { 10, 14, -35, 1111 },
			["Dohrow|pagle"] = { 9, 14, -3, 1128 },
			["Dominis|lei-shen"] = { 18, 5, 127, 82 },
			["Phöoba|pagle"] = { 9, 14, -19, 1130 },
			["Feeldarkness|pagle"] = { 11, 11, 93, 1337 },
			["Statticw|arugal-au"] = { 9, 12, -93, 851 },
			["Guttaww|raden"] = { 15, 5, 239, 838 },
			["Icarryhim|galakras"] = { 12, 8, -4, 961 },
			["Moneymay|pagle"] = { 10, 10, 17, 162 },
			["Naïlo|galakras"] = { 12, 8, 187, 975 },
			["Nøved|pagle"] = { 7, 12, -20, 1188 },
			["Reckology|raden"] = { 9, 9, -64, 1169 },
			["Orcsamabin|pagle"] = { 9, 6, 67, 1031 },
			["Brètt|raden"] = { 5, 9, 86, 1388 },
			["Miposhká|lei-shen"] = { 7, 7, 38, 1087 },
			["Totemzz|immerseus"] = { 7, 7, 121, 987 },
			["Fctry|raden"] = { 5, 7, -33, 1148 },
			["Marathonpro|pagle"] = { 7, 5, 89, 861 },
			["Rëyy|raden"] = { 5, 7, -18, 1147 },
			["Saintjuan|raden"] = { 12, 0, 110, 1118 },
			["Shiski|raden"] = { 7, 5, 90, 1015 },
			["Windstorm|raden"] = { 12, 0, 89, 1150 },
			["Dankorbs|pagle"] = { 5, 6, 3, 1227 },
			["Fingrplay|raden"] = { 8, 3, 66, 1331 },
			["Gigasimpx|pagle"] = { 5, 6, 33, 1221 },
			["Roach|raden"] = { 7, 4, 38, 1072 },
			["Stattic|arugal-au"] = { 10, 1, 40, 1376 },
			["Ynweaver|nazgrim"] = { 10, 1, 46, 1221 },
			["Nuzzles|raden"] = { 6, 4, 22, 1094 },
			["Sadarade|raden"] = { 6, 4, 15, 1093 },
			["Lapancha|pagle"] = { 7, 2, 42, 1236 },
			["Yitsung|pagle"] = { 0, 9, 0, 1204 },
			["Bagelcave|nazgrim"] = { 4, 4, 7, 1378 },
			["Cconsequence|raden"] = { 1, 6, -44, 850 },
			["Daddypompum|raden"] = { 6, 1, 31, 1041 },
			["Dèèdaniels|lei-shen"] = { 4, 3, 6, 121 },
			["Innoofirgize|raden"] = { 2, 5, -104, 19 },
			["Røach|raden"] = { 4, 3, 8, 954 },
			["Xotchita|raden"] = { 4, 3, 57, 952 },
			["Bichsluvsosa|pagle"] = { 3, 3, 2, 977 },
			["Buubookittyf|pagle"] = { 3, 3, 9, 1401 },
			["Crapes|pagle"] = { 1, 5, 20, 1375 },
			["Crepes|pagle"] = { 2, 4, -19, 1036 },
			["Djsol|pagle"] = { 6, 0, 54, 141 },
			["Lunchmeat|nazgrim"] = { 6, 0, 52, 141 },
			["Seitanic|pagle"] = { 2, 4, -13, 1429 },
			["Serenitylol|raden"] = { 6, 0, 68, 917 },
			["Tharealnerds|pagle"] = { 1, 5, -40, 1375 },
			["Trapbot|raden"] = { 6, 0, 52, 899 },
			["Daburghcuz|pagle"] = { 2, 3, -13, 1243 },
			["Enhanstow|galakras"] = { 2, 3, 23, 1246 },
			["Mmoöppmmægee|raden"] = { 1, 4, -36, 971 },
			["Statticdr|arugal-au"] = { 3, 2, 16, 54 },
			["Xunamated|raden"] = { 1, 4, 22, 1400 },
			["Lukew|pagle"] = { 1, 3, -24, 1402 },
			["Savvy|immerseus"] = { 1, 3, 18, 18 },
			["Spongebobfan|raden"] = { 1, 3, 17, 1146 },
			["Statt|arugal-au"] = { 1, 3, -31, 884 },
			["Albomane|pagle"] = { 0, 3, 0, 162 },
			["Bobertx|raden"] = { 2, 1, 3, 861 },
			["Forbes|pagle"] = { 3, 0, 24, 1375 },
			["Deedanielss|lei-shen"] = { 0, 2, -12, 136 },
			["Fingérplay|galakras"] = { 0, 2, -12, 1188 },
			["Ggegorg|pagle"] = { 0, 2, -14, 1075 },
			["Juul|raden"] = { 0, 2, -17, 992 },
			["Lichkinng|pagle"] = { 0, 2, -16, 1097 },
			["Maddlexie|pagle"] = { 0, 2, -24, 992 },
			["Mistyxo|raden"] = { 1, 1, -1, 1081 },
			["Nebupeach|nazgrim"] = { 1, 1, 1, 1063 },
			["Hewters|lei-shen"] = { 0, 1, -1, 1221 },
			["Kerm|pagle"] = { 1, 0, 16, 1429 },
			["Nerdster|pagle"] = { 0, 1, -13, 1326 },
			["Pizzacrap|pagle"] = { 0, 1, -5, 1322 },
			["Sheerwill|pagle"] = { 0, 1, -4, 1375 },
		},
	},
}

