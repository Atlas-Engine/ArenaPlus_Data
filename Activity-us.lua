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
	built = 1798408785,
	builtText = "2026-12-27 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 3, 21, -60, 592 },
			["Nebuboom|nazgrim"] = { 3, 21, -56, 600 },
			["Dominis|lei-shen"] = { 15, 5, 111, 656 },
			["Guttaww|raden"] = { 15, 5, 239, 658 },
			["Atreyuz|galakras"] = { 11, 7, 1, 690 },
			["Dankenbrew|lei-shen"] = { 11, 7, -6, 691 },
			["Cconsequence|raden"] = { 1, 6, -44, 670 },
			["Marathonpro|pagle"] = { 3, 3, 23, 681 },
			["Trapbot|raden"] = { 6, 0, 52, 719 },
			["Statt|arugal-au"] = { 1, 3, -31, 704 },
			["Bobertx|raden"] = { 2, 1, 3, 681 },
			["Statticw|arugal-au"] = { 0, 3, -41, 671 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingerplay|galakras"] = { 17, 17, 47, 884 },
			["Atreyuz|galakras"] = { 16, 12, -2, 690 },
			["Dankenbrew|lei-shen"] = { 16, 12, -12, 691 },
			["Dat|raden"] = { 3, 24, -80, 592 },
			["Lukesmash|raden"] = { 16, 11, 61, 952 },
			["Nebuboom|nazgrim"] = { 3, 24, -75, 600 },
			["Porkchopx|nazgrim"] = { 16, 11, 24, 951 },
			["Feeldarkness|pagle"] = { 12, 14, 103, 1157 },
			["Arianagrànde|raden"] = { 10, 14, 7, 931 },
			["Questopresto|nazgrim"] = { 10, 14, -35, 931 },
			["Dohrow|pagle"] = { 9, 14, -3, 948 },
			["Phöoba|pagle"] = { 9, 14, -19, 950 },
			["Statticw|arugal-au"] = { 9, 12, -93, 671 },
			["Dominis|lei-shen"] = { 15, 5, 111, 656 },
			["Guttaww|raden"] = { 15, 5, 239, 658 },
			["Icarryhim|galakras"] = { 12, 8, -4, 781 },
			["Naïlo|galakras"] = { 12, 8, 187, 795 },
			["Nøved|pagle"] = { 7, 12, -20, 1008 },
			["Reckology|raden"] = { 9, 9, -64, 989 },
			["Moneymay|pagle"] = { 10, 7, 50, 861 },
			["Fingerplay|raden"] = { 4, 11, -42, 1273 },
			["Orcsamabin|pagle"] = { 9, 6, 67, 851 },
			["Brètt|raden"] = { 5, 9, 86, 1208 },
			["Crossottar|pagle"] = { 5, 9, 41, 1206 },
			["Miposhká|lei-shen"] = { 7, 7, 38, 907 },
			["Totemzz|immerseus"] = { 7, 7, 121, 807 },
			["Fctry|raden"] = { 5, 7, -33, 968 },
			["Marathonpro|pagle"] = { 7, 5, 89, 681 },
			["Rëyy|raden"] = { 5, 7, -18, 967 },
			["Saintjuan|raden"] = { 12, 0, 110, 938 },
			["Shiski|raden"] = { 7, 5, 90, 835 },
			["Windstorm|raden"] = { 12, 0, 89, 970 },
			["Dankorbs|pagle"] = { 5, 6, 3, 1047 },
			["Fingrplay|raden"] = { 8, 3, 66, 1151 },
			["Gigasimpx|pagle"] = { 5, 6, 33, 1041 },
			["Roach|raden"] = { 7, 4, 38, 892 },
			["Stattic|arugal-au"] = { 10, 1, 40, 1196 },
			["Ynweaver|nazgrim"] = { 10, 1, 46, 1041 },
			["Nuzzles|raden"] = { 6, 4, 22, 914 },
			["Sadarade|raden"] = { 6, 4, 15, 913 },
			["Lapancha|pagle"] = { 7, 2, 42, 1056 },
			["Yitsung|pagle"] = { 0, 9, 0, 1024 },
			["Bagelcave|nazgrim"] = { 4, 4, 7, 1198 },
			["Kerm|pagle"] = { 4, 4, 8, 1249 },
			["Seitanic|pagle"] = { 4, 4, 8, 1249 },
			["Cconsequence|raden"] = { 1, 6, -44, 670 },
			["Daddypompum|raden"] = { 6, 1, 31, 861 },
			["Røach|raden"] = { 4, 3, 8, 774 },
			["Xotchita|raden"] = { 4, 3, 57, 772 },
			["Bichsluvsosa|pagle"] = { 3, 3, 2, 797 },
			["Buubookittyf|pagle"] = { 3, 3, 9, 1221 },
			["Crapes|pagle"] = { 1, 5, 20, 1195 },
			["Crepes|pagle"] = { 2, 4, -19, 856 },
			["Serenitylol|raden"] = { 6, 0, 68, 737 },
			["Tharealnerds|pagle"] = { 1, 5, -40, 1195 },
			["Trapbot|raden"] = { 6, 0, 52, 719 },
			["Daburghcuz|pagle"] = { 2, 3, -13, 1063 },
			["Enhanstow|galakras"] = { 2, 3, 23, 1066 },
			["Mmoöppmmægee|raden"] = { 1, 4, -36, 791 },
			["Statt|arugal-au"] = { 2, 3, -28, 704 },
			["Xunamated|raden"] = { 1, 4, 22, 1220 },
			["Lukew|pagle"] = { 1, 3, -24, 1222 },
			["Spongebobfan|raden"] = { 1, 3, 17, 965 },
			["Bobertx|raden"] = { 2, 1, 3, 681 },
			["Forbes|pagle"] = { 3, 0, 24, 1195 },
			["Statticdr|arugal-au"] = { 2, 1, 11, 743 },
			["Fingérplay|galakras"] = { 0, 2, -12, 1008 },
			["Ggegorg|pagle"] = { 0, 2, -14, 895 },
			["Juul|raden"] = { 0, 2, -17, 812 },
			["Lichkinng|pagle"] = { 0, 2, -16, 917 },
			["Maddlexie|pagle"] = { 0, 2, -24, 812 },
			["Mistyxo|raden"] = { 1, 1, -1, 901 },
			["Nebupeach|nazgrim"] = { 1, 1, 1, 883 },
			["Charleez|nazgrim"] = { 0, 1, -9, 1367 },
			["Hewters|lei-shen"] = { 0, 1, -1, 1041 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 1367 },
			["Nerdster|pagle"] = { 0, 1, -13, 1146 },
			["Pizzacrap|pagle"] = { 0, 1, -5, 1142 },
			["Sheerwill|pagle"] = { 0, 1, -4, 1195 },
		},
	},
}

