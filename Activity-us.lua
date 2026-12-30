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
	built = 1798667987,
	builtText = "2026-12-30 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 2, 0, 13, 46 },
			["Inmate|galakras"] = { 2, 0, 17, 46 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 2, 0, 13, 46 },
			["Inmate|galakras"] = { 2, 0, 17, 46 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cconsequence|raden"] = { 2, 0, 13, 46 },
			["Inmate|galakras"] = { 2, 0, 17, 46 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zurrago|pagle"] = { 1, 9, -8, 560 },
			["Questopresto|nazgrim"] = { 3, 6, -24, 559 },
			["Zuragoo|pagle"] = { 1, 8, -48, 696 },
			["Boopthefist|raden"] = { 7, 1, 103, 573 },
			["Nebuboom|nazgrim"] = { 1, 7, 3, 598 },
			["Lukesmash|raden"] = { 5, 1, 26, 641 },
			["Porkchopx|nazgrim"] = { 5, 1, 23, 643 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 646 },
			["Åuditore|raden"] = { 2, 0, 6, 613 },
			["Cconsequence|raden"] = { 2, 0, 13, 46 },
			["Inmate|galakras"] = { 2, 0, 17, 46 },
			["Moneymay|pagle"] = { 0, 2, -18, 698 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 30, -45, 696 },
			["Äñtòñçhígûrh|raden"] = { 23, 17, -85, 814 },
			["Virtuoso|raden"] = { 23, 17, -85, 814 },
			["Questopresto|nazgrim"] = { 13, 17, -30, 559 },
			["Atreyuz|galakras"] = { 11, 11, 56, 914 },
			["Dankenbrew|lei-shen"] = { 11, 11, 49, 935 },
			["Nebuboom|nazgrim"] = { 6, 14, 38, 598 },
			["Icarryhim|galakras"] = { 9, 9, -15, 813 },
			["Naïlo|galakras"] = { 9, 9, 53, 793 },
			["Maddlexie|pagle"] = { 9, 8, 19, 990 },
			["Saintjuan|raden"] = { 9, 8, -36, 961 },
			["Lunchmeat|nazgrim"] = { 5, 10, -6, 766 },
			["Lukesmash|raden"] = { 10, 4, 38, 641 },
			["Porkchopx|nazgrim"] = { 10, 4, 33, 643 },
			["Statt|arugal-au"] = { 8, 6, -5, 756 },
			["Djswaglordz|raden"] = { 11, 2, 183, 766 },
			["Daburghcuz|pagle"] = { 5, 7, 4, 1042 },
			["Lukehunts|nazgrim"] = { 5, 7, -3, 723 },
			["Abracadabra|nazgrim"] = { 6, 5, 54, 1068 },
			["Methie|pagle"] = { 6, 5, 95, 1093 },
			["Killstrike|immerseus"] = { 5, 5, 39, 1050 },
			["Mikaylaa|raden"] = { 6, 4, 25, 976 },
			["Xatica|pagle"] = { 4, 6, -24, 1019 },
			["Zurrago|pagle"] = { 1, 9, -8, 560 },
			["Arianagrànde|raden"] = { 4, 5, 21, 960 },
			["Daddypompum|raden"] = { 7, 2, 44, 989 },
			["Nøved|pagle"] = { 2, 7, -10, 737 },
			["Spongeboby|pagle"] = { 7, 2, 26, 983 },
			["Boopthefist|raden"] = { 7, 1, 103, 573 },
			["Moneymay|pagle"] = { 2, 6, -23, 698 },
			["Pisch|arugal-au"] = { 4, 4, -24, 780 },
			["Charleez|nazgrim"] = { 3, 4, -13, 791 },
			["Glinna|raden"] = { 2, 5, -74, 1126 },
			["Hazí|pagle"] = { 2, 5, 10, 842 },
			["Liopleurodon|nazgrim"] = { 3, 4, -5, 1062 },
			["Lukexl|nazgrim"] = { 3, 4, -13, 791 },
			["Michaaeell|pagle"] = { 3, 4, 0, 1059 },
			["Romanticide|raden"] = { 5, 2, 106, 745 },
			["Absolutzero|nazgrim"] = { 4, 2, 37, 1188 },
			["Dásh|nazgrim"] = { 3, 3, 8, 723 },
			["Dohrow|pagle"] = { 4, 2, 37, 873 },
			["Drewwd|nazgrim"] = { 2, 4, 0, 1049 },
			["Ihuntyourmum|arugal-au"] = { 2, 4, -10, 966 },
			["Mmoöppmmægee|raden"] = { 4, 2, 11, 1018 },
			["Phöoba|pagle"] = { 4, 2, 36, 874 },
			["Shìftkey|raden"] = { 2, 4, -20, 946 },
			["Stephblurryz|raden"] = { 4, 2, 36, 722 },
			["Theweave|raden"] = { 4, 2, 1, 1047 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 646 },
			["Mistyxo|raden"] = { 3, 2, 4, 897 },
			["Nebupeach|nazgrim"] = { 3, 2, 9, 892 },
			["Annikà|nazgrim"] = { 1, 3, -17, 802 },
			["Apechamp|raden"] = { 2, 2, 12, 1114 },
			["Dankenshroom|lei-shen"] = { 2, 2, 3, 1016 },
			["Sponsorz|raden"] = { 2, 2, 16, 1113 },
			["Stitchesx|galakras"] = { 3, 1, 9, 1306 },
			["Artlight|nazgrim"] = { 1, 2, -9, 1126 },
			["Feeldarkness|pagle"] = { 1, 2, 7, 911 },
			["Lavablob|pagle"] = { 0, 3, -11, 1221 },
			["Xatyka|pagle"] = { 3, 0, 26, 990 },
			["Åuditore|raden"] = { 2, 0, 6, 613 },
			["Cconsequence|raden"] = { 2, 0, 13, 46 },
			["Champlock|raden"] = { 0, 2, -18, 1157 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 812 },
			["Inmate|galakras"] = { 2, 0, 17, 46 },
			["Killshot|immerseus"] = { 0, 2, -18, 1114 },
			["Pzychoze|lei-shen"] = { 0, 2, -15, 46 },
			["Slumpfoo|raden"] = { 2, 0, 30, 781 },
			["Someidiot|raden"] = { 0, 2, -23, 1157 },
			["Statticmw|arugal-au"] = { 1, 1, 0, 894 },
			["Teatable|raden"] = { 2, 0, 11, 1057 },
			["Guttaww|raden"] = { 1, 0, 3, 1306 },
			["Jujubeanz|raden"] = { 0, 1, -9, 1182 },
			["Musician|raden"] = { 0, 1, -22, 1126 },
			["Noskillewt|raden"] = { 1, 0, 6, 1306 },
			["Stealurgirl|raden"] = { 0, 1, -22, 1126 },
		},
	},
}

