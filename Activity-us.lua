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
	built = 1798671589,
	builtText = "2026-12-30 05:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Artlight|nazgrim"] = { 0, 2, -19, 9 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 26 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Artlight|nazgrim"] = { 0, 2, -19, 9 },
			["Cconsequence|raden"] = { 2, 0, 13, 106 },
			["Inmate|galakras"] = { 2, 0, 17, 106 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 106 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 26 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 22 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Artlight|nazgrim"] = { 0, 2, -19, 9 },
			["Cconsequence|raden"] = { 2, 0, 13, 106 },
			["Inmate|galakras"] = { 2, 0, 17, 106 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 106 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 26 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 22 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zurrago|pagle"] = { 1, 9, -8, 620 },
			["Questopresto|nazgrim"] = { 3, 6, -24, 619 },
			["Boopthefist|raden"] = { 7, 1, 103, 633 },
			["Nebuboom|nazgrim"] = { 1, 7, 3, 658 },
			["Lukesmash|raden"] = { 5, 1, 26, 701 },
			["Porkchopx|nazgrim"] = { 5, 1, 23, 703 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 706 },
			["Artlight|nazgrim"] = { 0, 2, -19, 9 },
			["Åuditore|raden"] = { 2, 0, 6, 673 },
			["Cconsequence|raden"] = { 2, 0, 13, 106 },
			["Inmate|galakras"] = { 2, 0, 17, 106 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 106 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 26 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 22 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 30, -45, 756 },
			["Äñtòñçhígûrh|raden"] = { 23, 17, -85, 874 },
			["Virtuoso|raden"] = { 23, 17, -85, 874 },
			["Questopresto|nazgrim"] = { 13, 17, -30, 619 },
			["Atreyuz|galakras"] = { 11, 11, 56, 974 },
			["Dankenbrew|lei-shen"] = { 11, 11, 49, 995 },
			["Nebuboom|nazgrim"] = { 6, 14, 38, 658 },
			["Icarryhim|galakras"] = { 9, 9, -15, 873 },
			["Naïlo|galakras"] = { 9, 9, 53, 853 },
			["Maddlexie|pagle"] = { 9, 8, 19, 1050 },
			["Saintjuan|raden"] = { 9, 8, -36, 1021 },
			["Lunchmeat|nazgrim"] = { 5, 10, -6, 826 },
			["Lukesmash|raden"] = { 10, 4, 38, 701 },
			["Porkchopx|nazgrim"] = { 10, 4, 33, 703 },
			["Statt|arugal-au"] = { 8, 6, -5, 816 },
			["Djswaglordz|raden"] = { 11, 2, 183, 826 },
			["Daburghcuz|pagle"] = { 5, 7, 4, 1102 },
			["Lukehunts|nazgrim"] = { 5, 7, -3, 783 },
			["Abracadabra|nazgrim"] = { 6, 5, 54, 1129 },
			["Methie|pagle"] = { 6, 5, 95, 1153 },
			["Killstrike|immerseus"] = { 5, 5, 39, 1110 },
			["Mikaylaa|raden"] = { 6, 4, 25, 1036 },
			["Xatica|pagle"] = { 4, 6, -24, 1079 },
			["Zurrago|pagle"] = { 1, 9, -8, 620 },
			["Arianagrànde|raden"] = { 4, 5, 21, 1020 },
			["Daddypompum|raden"] = { 7, 2, 44, 1049 },
			["Nøved|pagle"] = { 2, 7, -10, 797 },
			["Spongeboby|pagle"] = { 7, 2, 26, 1043 },
			["Boopthefist|raden"] = { 7, 1, 103, 633 },
			["Moneymay|pagle"] = { 2, 6, -23, 758 },
			["Pisch|arugal-au"] = { 4, 4, -24, 840 },
			["Absolutzero|nazgrim"] = { 4, 3, 28, 26 },
			["Charleez|nazgrim"] = { 3, 4, -13, 851 },
			["Glinna|raden"] = { 2, 5, -74, 1186 },
			["Hazí|pagle"] = { 2, 5, 10, 902 },
			["Liopleurodon|nazgrim"] = { 3, 4, -5, 1122 },
			["Lukexl|nazgrim"] = { 3, 4, -13, 851 },
			["Michaaeell|pagle"] = { 3, 4, 0, 1119 },
			["Romanticide|raden"] = { 5, 2, 106, 805 },
			["Dásh|nazgrim"] = { 3, 3, 8, 783 },
			["Dohrow|pagle"] = { 4, 2, 37, 933 },
			["Drewwd|nazgrim"] = { 2, 4, 0, 1109 },
			["Ihuntyourmum|arugal-au"] = { 2, 4, -10, 1026 },
			["Mmoöppmmægee|raden"] = { 4, 2, 11, 1078 },
			["Phöoba|pagle"] = { 4, 2, 36, 934 },
			["Shìftkey|raden"] = { 2, 4, -20, 1006 },
			["Stephblurryz|raden"] = { 4, 2, 36, 782 },
			["Theweave|raden"] = { 4, 2, 1, 1107 },
			["Artlight|nazgrim"] = { 1, 4, -28, 9 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 706 },
			["Mistyxo|raden"] = { 3, 2, 4, 957 },
			["Nebupeach|nazgrim"] = { 3, 2, 9, 952 },
			["Annikà|nazgrim"] = { 1, 3, -17, 862 },
			["Apechamp|raden"] = { 2, 2, 12, 1174 },
			["Dankenshroom|lei-shen"] = { 2, 2, 3, 1076 },
			["Sponsorz|raden"] = { 2, 2, 16, 1173 },
			["Stitchesx|galakras"] = { 3, 1, 9, 1366 },
			["Feeldarkness|pagle"] = { 1, 2, 7, 971 },
			["Lavablob|pagle"] = { 0, 3, -11, 1281 },
			["Xatyka|pagle"] = { 3, 0, 26, 1050 },
			["Åuditore|raden"] = { 2, 0, 6, 673 },
			["Cconsequence|raden"] = { 2, 0, 13, 106 },
			["Champlock|raden"] = { 0, 2, -18, 1217 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 872 },
			["Inmate|galakras"] = { 2, 0, 17, 106 },
			["Killshot|immerseus"] = { 0, 2, -18, 1174 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 106 },
			["Slumpfoo|raden"] = { 2, 0, 30, 841 },
			["Someidiot|raden"] = { 0, 2, -23, 1217 },
			["Statticmw|arugal-au"] = { 1, 1, 0, 954 },
			["Teatable|raden"] = { 2, 0, 11, 1117 },
			["Guttaww|raden"] = { 1, 0, 3, 1366 },
			["Jujubeanz|raden"] = { 0, 1, -9, 1242 },
			["Musician|raden"] = { 0, 1, -22, 1186 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 22 },
			["Noskillewt|raden"] = { 1, 0, 6, 1366 },
			["Stealurgirl|raden"] = { 0, 1, -22, 1186 },
		},
	},
}

