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
	built = 1798401590,
	builtText = "2026-12-27 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 3, 21, -60, 472 },
			["Nebuboom|nazgrim"] = { 3, 21, -56, 480 },
			["Dominis|lei-shen"] = { 15, 5, 111, 536 },
			["Guttaww|raden"] = { 15, 5, 239, 538 },
			["Atreyuz|galakras"] = { 11, 7, 1, 570 },
			["Dankenbrew|lei-shen"] = { 11, 7, -6, 571 },
			["Cconsequence|raden"] = { 1, 6, -44, 550 },
			["Røach|raden"] = { 4, 3, 8, 654 },
			["Xotchita|raden"] = { 4, 3, 57, 652 },
			["Icarryhim|galakras"] = { 3, 3, -12, 661 },
			["Marathonpro|pagle"] = { 3, 3, 23, 561 },
			["Naïlo|galakras"] = { 3, 3, 45, 675 },
			["Serenitylol|raden"] = { 6, 0, 68, 617 },
			["Shiski|raden"] = { 3, 3, 24, 715 },
			["Trapbot|raden"] = { 6, 0, 52, 599 },
			["Statt|arugal-au"] = { 1, 3, -31, 584 },
			["Totemzz|immerseus"] = { 0, 4, 0, 687 },
			["Bobertx|raden"] = { 2, 1, 3, 561 },
			["Statticw|arugal-au"] = { 0, 3, -41, 551 },
			["Bichsluvsosa|pagle"] = { 2, 0, 28, 677 },
			["Juul|raden"] = { 0, 2, -17, 692 },
			["Maddlexie|pagle"] = { 0, 2, -24, 692 },
			["Mmoöppmmægee|raden"] = { 0, 2, -21, 671 },
			["Statticdr|arugal-au"] = { 2, 0, 22, 624 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingerplay|galakras"] = { 17, 17, 47, 764 },
			["Guttaww|raden"] = { 22, 9, 373, 538 },
			["Atreyuz|galakras"] = { 16, 12, -2, 570 },
			["Dankenbrew|lei-shen"] = { 16, 12, -12, 571 },
			["Dat|raden"] = { 3, 24, -80, 472 },
			["Lukesmash|raden"] = { 16, 11, 61, 832 },
			["Nebuboom|nazgrim"] = { 3, 24, -75, 480 },
			["Porkchopx|nazgrim"] = { 16, 11, 24, 831 },
			["Feeldarkness|pagle"] = { 12, 14, 103, 1037 },
			["Arianagrànde|raden"] = { 10, 14, 7, 811 },
			["Questopresto|nazgrim"] = { 10, 14, -35, 811 },
			["Dohrow|pagle"] = { 9, 14, -3, 828 },
			["Phöoba|pagle"] = { 9, 14, -19, 830 },
			["Statticw|arugal-au"] = { 9, 12, -93, 551 },
			["Dominis|lei-shen"] = { 15, 5, 111, 536 },
			["Icarryhim|galakras"] = { 12, 8, -4, 661 },
			["Naïlo|galakras"] = { 12, 8, 187, 675 },
			["Nøved|pagle"] = { 7, 12, -20, 888 },
			["Reckology|raden"] = { 9, 9, -64, 869 },
			["Moneymay|pagle"] = { 10, 7, 50, 741 },
			["Fingerplay|raden"] = { 4, 11, -42, 1153 },
			["Lapancha|pagle"] = { 8, 7, -1, 936 },
			["Orcsamabin|pagle"] = { 9, 6, 67, 731 },
			["Brètt|raden"] = { 5, 9, 86, 1088 },
			["Crossottar|pagle"] = { 5, 9, 41, 1087 },
			["Miposhká|lei-shen"] = { 7, 7, 38, 787 },
			["Totemzz|immerseus"] = { 7, 7, 121, 687 },
			["Fctry|raden"] = { 5, 7, -33, 848 },
			["Marathonpro|pagle"] = { 7, 5, 89, 561 },
			["Rëyy|raden"] = { 5, 7, -18, 847 },
			["Saintjuan|raden"] = { 12, 0, 110, 818 },
			["Shiski|raden"] = { 7, 5, 90, 715 },
			["Windstorm|raden"] = { 12, 0, 89, 850 },
			["Dankorbs|pagle"] = { 5, 6, 3, 927 },
			["Fingrplay|raden"] = { 8, 3, 66, 1031 },
			["Gigasimpx|pagle"] = { 5, 6, 33, 921 },
			["Roach|raden"] = { 7, 4, 38, 772 },
			["Stattic|arugal-au"] = { 10, 1, 40, 1076 },
			["Ynweaver|nazgrim"] = { 10, 1, 46, 921 },
			["Nuzzles|raden"] = { 6, 4, 22, 794 },
			["Sadarade|raden"] = { 6, 4, 15, 793 },
			["Yitsung|pagle"] = { 0, 9, 0, 904 },
			["Bagelcave|nazgrim"] = { 4, 4, 7, 1078 },
			["Kerm|pagle"] = { 4, 4, 8, 1129 },
			["Seitanic|pagle"] = { 4, 4, 8, 1129 },
			["Cconsequence|raden"] = { 1, 6, -44, 550 },
			["Daddypompum|raden"] = { 6, 1, 31, 741 },
			["Røach|raden"] = { 4, 3, 8, 654 },
			["Xotchita|raden"] = { 4, 3, 57, 652 },
			["Bichsluvsosa|pagle"] = { 3, 3, 2, 677 },
			["Buubookittyf|pagle"] = { 3, 3, 9, 1101 },
			["Crapes|pagle"] = { 1, 5, 20, 1075 },
			["Crepes|pagle"] = { 2, 4, -19, 736 },
			["Killshot|immerseus"] = { 1, 5, -39, 1348 },
			["Serenitylol|raden"] = { 6, 0, 68, 617 },
			["Tharealnerds|pagle"] = { 1, 5, -40, 1075 },
			["Trapbot|raden"] = { 6, 0, 52, 599 },
			["Daburghcuz|pagle"] = { 2, 3, -13, 943 },
			["Enhanstow|galakras"] = { 2, 3, 23, 946 },
			["Isåbell|pagle"] = { 5, 0, 38, 1388 },
			["Mmoöppmmægee|raden"] = { 1, 4, -36, 671 },
			["Pinkisntwell|immerseus"] = { 3, 2, -19, 1424 },
			["Statt|arugal-au"] = { 2, 3, -28, 584 },
			["Xunamated|raden"] = { 1, 4, 22, 1100 },
			["Lukew|pagle"] = { 1, 3, -24, 1102 },
			["Shòckwâve|galakras"] = { 2, 2, 21, 1423 },
			["Spongebobfan|raden"] = { 1, 3, 17, 846 },
			["Bobertx|raden"] = { 2, 1, 3, 561 },
			["Forbes|pagle"] = { 3, 0, 24, 1075 },
			["Ironheart|lei-shen"] = { 0, 3, -4, 1405 },
			["Noskillewt|raden"] = { 2, 1, 31, 1340 },
			["Statticdr|arugal-au"] = { 2, 1, 11, 624 },
			["Fingérplay|galakras"] = { 0, 2, -12, 888 },
			["Ggegorg|pagle"] = { 0, 2, -14, 775 },
			["Juul|raden"] = { 0, 2, -17, 692 },
			["Lichkinng|pagle"] = { 0, 2, -16, 797 },
			["Maddlexie|pagle"] = { 0, 2, -24, 692 },
			["Mistyxo|raden"] = { 1, 1, -1, 781 },
			["Nebupeach|nazgrim"] = { 1, 1, 1, 763 },
			["Charleez|nazgrim"] = { 0, 1, -9, 1247 },
			["Hewters|lei-shen"] = { 0, 1, -1, 921 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 1247 },
			["Nerdster|pagle"] = { 0, 1, -13, 1026 },
			["Pizzacrap|pagle"] = { 0, 1, -5, 1022 },
			["Sheerwill|pagle"] = { 0, 1, -4, 1075 },
		},
	},
}

