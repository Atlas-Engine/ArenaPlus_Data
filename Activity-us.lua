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
	built = 1798405188,
	builtText = "2026-12-27 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 3, 21, -60, 532 },
			["Nebuboom|nazgrim"] = { 3, 21, -56, 540 },
			["Dominis|lei-shen"] = { 15, 5, 111, 596 },
			["Guttaww|raden"] = { 15, 5, 239, 598 },
			["Atreyuz|galakras"] = { 11, 7, 1, 630 },
			["Dankenbrew|lei-shen"] = { 11, 7, -6, 631 },
			["Cconsequence|raden"] = { 1, 6, -44, 610 },
			["Røach|raden"] = { 4, 3, 8, 714 },
			["Xotchita|raden"] = { 4, 3, 57, 712 },
			["Marathonpro|pagle"] = { 3, 3, 23, 621 },
			["Serenitylol|raden"] = { 6, 0, 68, 677 },
			["Trapbot|raden"] = { 6, 0, 52, 659 },
			["Statt|arugal-au"] = { 1, 3, -31, 644 },
			["Bobertx|raden"] = { 2, 1, 3, 621 },
			["Statticw|arugal-au"] = { 0, 3, -41, 611 },
			["Statticdr|arugal-au"] = { 2, 0, 22, 684 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Fingerplay|galakras"] = { 17, 17, 47, 824 },
			["Guttaww|raden"] = { 22, 9, 373, 598 },
			["Atreyuz|galakras"] = { 16, 12, -2, 630 },
			["Dankenbrew|lei-shen"] = { 16, 12, -12, 631 },
			["Dat|raden"] = { 3, 24, -80, 532 },
			["Lukesmash|raden"] = { 16, 11, 61, 892 },
			["Nebuboom|nazgrim"] = { 3, 24, -75, 540 },
			["Porkchopx|nazgrim"] = { 16, 11, 24, 891 },
			["Feeldarkness|pagle"] = { 12, 14, 103, 1097 },
			["Arianagrànde|raden"] = { 10, 14, 7, 871 },
			["Questopresto|nazgrim"] = { 10, 14, -35, 871 },
			["Dohrow|pagle"] = { 9, 14, -3, 888 },
			["Phöoba|pagle"] = { 9, 14, -19, 890 },
			["Statticw|arugal-au"] = { 9, 12, -93, 611 },
			["Dominis|lei-shen"] = { 15, 5, 111, 596 },
			["Icarryhim|galakras"] = { 12, 8, -4, 721 },
			["Naïlo|galakras"] = { 12, 8, 187, 735 },
			["Nøved|pagle"] = { 7, 12, -20, 948 },
			["Reckology|raden"] = { 9, 9, -64, 929 },
			["Moneymay|pagle"] = { 10, 7, 50, 801 },
			["Fingerplay|raden"] = { 4, 11, -42, 1213 },
			["Lapancha|pagle"] = { 8, 7, -1, 996 },
			["Orcsamabin|pagle"] = { 9, 6, 67, 791 },
			["Brètt|raden"] = { 5, 9, 86, 1148 },
			["Crossottar|pagle"] = { 5, 9, 41, 1147 },
			["Miposhká|lei-shen"] = { 7, 7, 38, 847 },
			["Totemzz|immerseus"] = { 7, 7, 121, 747 },
			["Fctry|raden"] = { 5, 7, -33, 908 },
			["Marathonpro|pagle"] = { 7, 5, 89, 621 },
			["Rëyy|raden"] = { 5, 7, -18, 907 },
			["Saintjuan|raden"] = { 12, 0, 110, 878 },
			["Shiski|raden"] = { 7, 5, 90, 775 },
			["Windstorm|raden"] = { 12, 0, 89, 910 },
			["Dankorbs|pagle"] = { 5, 6, 3, 987 },
			["Fingrplay|raden"] = { 8, 3, 66, 1091 },
			["Gigasimpx|pagle"] = { 5, 6, 33, 981 },
			["Roach|raden"] = { 7, 4, 38, 832 },
			["Stattic|arugal-au"] = { 10, 1, 40, 1136 },
			["Ynweaver|nazgrim"] = { 10, 1, 46, 981 },
			["Nuzzles|raden"] = { 6, 4, 22, 854 },
			["Sadarade|raden"] = { 6, 4, 15, 853 },
			["Yitsung|pagle"] = { 0, 9, 0, 964 },
			["Bagelcave|nazgrim"] = { 4, 4, 7, 1138 },
			["Kerm|pagle"] = { 4, 4, 8, 1189 },
			["Seitanic|pagle"] = { 4, 4, 8, 1189 },
			["Cconsequence|raden"] = { 1, 6, -44, 610 },
			["Daddypompum|raden"] = { 6, 1, 31, 801 },
			["Røach|raden"] = { 4, 3, 8, 714 },
			["Xotchita|raden"] = { 4, 3, 57, 712 },
			["Bichsluvsosa|pagle"] = { 3, 3, 2, 737 },
			["Buubookittyf|pagle"] = { 3, 3, 9, 1161 },
			["Crapes|pagle"] = { 1, 5, 20, 1135 },
			["Crepes|pagle"] = { 2, 4, -19, 796 },
			["Killshot|immerseus"] = { 1, 5, -39, 1408 },
			["Serenitylol|raden"] = { 6, 0, 68, 677 },
			["Tharealnerds|pagle"] = { 1, 5, -40, 1135 },
			["Trapbot|raden"] = { 6, 0, 52, 659 },
			["Daburghcuz|pagle"] = { 2, 3, -13, 1003 },
			["Enhanstow|galakras"] = { 2, 3, 23, 1006 },
			["Mmoöppmmægee|raden"] = { 1, 4, -36, 731 },
			["Statt|arugal-au"] = { 2, 3, -28, 644 },
			["Xunamated|raden"] = { 1, 4, 22, 1160 },
			["Lukew|pagle"] = { 1, 3, -24, 1162 },
			["Spongebobfan|raden"] = { 1, 3, 17, 906 },
			["Bobertx|raden"] = { 2, 1, 3, 621 },
			["Forbes|pagle"] = { 3, 0, 24, 1135 },
			["Noskillewt|raden"] = { 2, 1, 31, 1400 },
			["Statticdr|arugal-au"] = { 2, 1, 11, 684 },
			["Fingérplay|galakras"] = { 0, 2, -12, 948 },
			["Ggegorg|pagle"] = { 0, 2, -14, 835 },
			["Juul|raden"] = { 0, 2, -17, 752 },
			["Lichkinng|pagle"] = { 0, 2, -16, 857 },
			["Maddlexie|pagle"] = { 0, 2, -24, 752 },
			["Mistyxo|raden"] = { 1, 1, -1, 841 },
			["Nebupeach|nazgrim"] = { 1, 1, 1, 823 },
			["Charleez|nazgrim"] = { 0, 1, -9, 1307 },
			["Hewters|lei-shen"] = { 0, 1, -1, 981 },
			["Lukexl|nazgrim"] = { 0, 1, -8, 1307 },
			["Nerdster|pagle"] = { 0, 1, -13, 1086 },
			["Pizzacrap|pagle"] = { 0, 1, -5, 1082 },
			["Sheerwill|pagle"] = { 0, 1, -4, 1135 },
		},
	},
}

