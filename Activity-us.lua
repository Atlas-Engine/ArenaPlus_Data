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
	built = 1798675188,
	builtText = "2026-12-30 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 6, 0, 32, 57 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 8, 0, 45, 57 },
			["Artlight|nazgrim"] = { 0, 2, -19, 69 },
			["Inmate|galakras"] = { 2, 0, 17, 166 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 166 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 86 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 82 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 8, 0, 45, 57 },
			["Artlight|nazgrim"] = { 0, 2, -19, 69 },
			["Inmate|galakras"] = { 2, 0, 17, 166 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 166 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 86 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 82 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zurrago|pagle"] = { 1, 9, -8, 680 },
			["Boopthefist|raden"] = { 7, 1, 103, 693 },
			["Cconsequence|raden"] = { 8, 0, 45, 57 },
			["Nebuboom|nazgrim"] = { 1, 7, 3, 718 },
			["Artlight|nazgrim"] = { 0, 2, -19, 69 },
			["Inmate|galakras"] = { 2, 0, 17, 166 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 166 },
			["Questopresto|nazgrim"] = { 0, 2, -19, 679 },
			["Absolutzero|nazgrim"] = { 0, 1, -9, 86 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 82 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 30, -45, 816 },
			["Äñtòñçhígûrh|raden"] = { 23, 17, -85, 934 },
			["Virtuoso|raden"] = { 23, 17, -85, 934 },
			["Questopresto|nazgrim"] = { 13, 17, -30, 679 },
			["Atreyuz|galakras"] = { 11, 11, 56, 1034 },
			["Dankenbrew|lei-shen"] = { 11, 11, 49, 1055 },
			["Nebuboom|nazgrim"] = { 6, 14, 38, 718 },
			["Icarryhim|galakras"] = { 9, 9, -15, 933 },
			["Naïlo|galakras"] = { 9, 9, 53, 913 },
			["Maddlexie|pagle"] = { 9, 8, 19, 1110 },
			["Saintjuan|raden"] = { 9, 8, -36, 1081 },
			["Lunchmeat|nazgrim"] = { 5, 10, -6, 886 },
			["Lukesmash|raden"] = { 10, 4, 38, 761 },
			["Porkchopx|nazgrim"] = { 10, 4, 33, 763 },
			["Statt|arugal-au"] = { 8, 6, -5, 876 },
			["Djswaglordz|raden"] = { 11, 2, 183, 886 },
			["Daburghcuz|pagle"] = { 5, 7, 4, 1162 },
			["Lukehunts|nazgrim"] = { 5, 7, -3, 843 },
			["Abracadabra|nazgrim"] = { 6, 5, 54, 1189 },
			["Methie|pagle"] = { 6, 5, 95, 1213 },
			["Killstrike|immerseus"] = { 5, 5, 39, 1170 },
			["Mikaylaa|raden"] = { 6, 4, 25, 1096 },
			["Xatica|pagle"] = { 4, 6, -24, 1139 },
			["Zurrago|pagle"] = { 1, 9, -8, 680 },
			["Arianagrànde|raden"] = { 4, 5, 21, 1080 },
			["Daddypompum|raden"] = { 7, 2, 44, 1109 },
			["Nøved|pagle"] = { 2, 7, -10, 857 },
			["Spongeboby|pagle"] = { 7, 2, 26, 1103 },
			["Boopthefist|raden"] = { 7, 1, 103, 693 },
			["Cconsequence|raden"] = { 8, 0, 45, 57 },
			["Moneymay|pagle"] = { 2, 6, -23, 818 },
			["Pisch|arugal-au"] = { 4, 4, -24, 900 },
			["Charleez|nazgrim"] = { 3, 4, -13, 911 },
			["Glinna|raden"] = { 2, 5, -74, 1246 },
			["Hazí|pagle"] = { 2, 5, 10, 962 },
			["Liopleurodon|nazgrim"] = { 3, 4, -5, 1182 },
			["Lukexl|nazgrim"] = { 3, 4, -13, 911 },
			["Michaaeell|pagle"] = { 3, 4, 0, 1179 },
			["Romanticide|raden"] = { 5, 2, 106, 865 },
			["Dásh|nazgrim"] = { 3, 3, 8, 843 },
			["Dohrow|pagle"] = { 4, 2, 37, 993 },
			["Drewwd|nazgrim"] = { 2, 4, 0, 1169 },
			["Ihuntyourmum|arugal-au"] = { 2, 4, -10, 1086 },
			["Mmoöppmmægee|raden"] = { 4, 2, 11, 1138 },
			["Phöoba|pagle"] = { 4, 2, 36, 994 },
			["Shìftkey|raden"] = { 2, 4, -20, 1066 },
			["Stephblurryz|raden"] = { 4, 2, 36, 842 },
			["Theweave|raden"] = { 4, 2, 1, 1167 },
			["Artlight|nazgrim"] = { 1, 4, -28, 69 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 766 },
			["Mistyxo|raden"] = { 3, 2, 4, 1017 },
			["Nebupeach|nazgrim"] = { 3, 2, 9, 1012 },
			["Absolutzero|nazgrim"] = { 1, 3, -20, 86 },
			["Annikà|nazgrim"] = { 1, 3, -17, 922 },
			["Apechamp|raden"] = { 2, 2, 12, 1234 },
			["Dankenshroom|lei-shen"] = { 2, 2, 3, 1136 },
			["Sponsorz|raden"] = { 2, 2, 16, 1233 },
			["Stitchesx|galakras"] = { 3, 1, 9, 1426 },
			["Feeldarkness|pagle"] = { 1, 2, 7, 1031 },
			["Lavablob|pagle"] = { 0, 3, -11, 1341 },
			["Xatyka|pagle"] = { 3, 0, 26, 1110 },
			["Åuditore|raden"] = { 2, 0, 6, 733 },
			["Champlock|raden"] = { 0, 2, -18, 1277 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 932 },
			["Inmate|galakras"] = { 2, 0, 17, 166 },
			["Killshot|immerseus"] = { 0, 2, -18, 1234 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 166 },
			["Slumpfoo|raden"] = { 2, 0, 30, 901 },
			["Someidiot|raden"] = { 0, 2, -23, 1277 },
			["Statticmw|arugal-au"] = { 1, 1, 0, 1014 },
			["Teatable|raden"] = { 2, 0, 11, 1177 },
			["Guttaww|raden"] = { 1, 0, 3, 1426 },
			["Jujubeanz|raden"] = { 0, 1, -9, 1302 },
			["Musician|raden"] = { 0, 1, -22, 1246 },
			["Mythologic|nazgrim"] = { 0, 1, -9, 82 },
			["Noskillewt|raden"] = { 1, 0, 6, 1426 },
			["Stealurgirl|raden"] = { 0, 1, -22, 1246 },
		},
	},
}

