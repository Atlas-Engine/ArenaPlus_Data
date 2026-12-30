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
	built = 1798664388,
	builtText = "2026-12-30 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 9, 25, -49, 636 },
			["Questopresto|nazgrim"] = { 9, 12, -28, 499 },
			["Lunchmeat|nazgrim"] = { 4, 10, -17, 706 },
			["Nebuboom|nazgrim"] = { 5, 9, 42, 538 },
			["Statt|arugal-au"] = { 8, 6, -5, 696 },
			["Djswaglordz|raden"] = { 11, 2, 183, 706 },
			["Zurrago|pagle"] = { 1, 9, -8, 500 },
			["Lukesmash|raden"] = { 7, 2, 34, 581 },
			["Nøved|pagle"] = { 2, 7, -10, 677 },
			["Porkchopx|nazgrim"] = { 7, 2, 31, 583 },
			["Boopthefist|raden"] = { 7, 1, 103, 513 },
			["Moneymay|pagle"] = { 2, 6, -23, 638 },
			["Romanticide|raden"] = { 5, 2, 106, 685 },
			["Dásh|nazgrim"] = { 3, 3, 8, 663 },
			["Lukehunts|nazgrim"] = { 3, 3, 5, 663 },
			["Stephblurryz|raden"] = { 4, 2, 36, 662 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 586 },
			["Åuditore|raden"] = { 2, 0, 6, 553 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 30, -45, 636 },
			["Äñtòñçhígûrh|raden"] = { 23, 17, -85, 754 },
			["Virtuoso|raden"] = { 23, 17, -85, 754 },
			["Questopresto|nazgrim"] = { 13, 17, -30, 499 },
			["Atreyuz|galakras"] = { 11, 11, 56, 854 },
			["Dankenbrew|lei-shen"] = { 11, 11, 49, 875 },
			["Nebuboom|nazgrim"] = { 6, 14, 38, 538 },
			["Icarryhim|galakras"] = { 9, 9, -15, 753 },
			["Naïlo|galakras"] = { 9, 9, 53, 733 },
			["Maddlexie|pagle"] = { 9, 8, 19, 930 },
			["Saintjuan|raden"] = { 9, 8, -36, 901 },
			["Lunchmeat|nazgrim"] = { 5, 10, -6, 706 },
			["Lukesmash|raden"] = { 10, 4, 38, 581 },
			["Porkchopx|nazgrim"] = { 10, 4, 33, 583 },
			["Statt|arugal-au"] = { 8, 6, -5, 696 },
			["Djswaglordz|raden"] = { 11, 2, 183, 706 },
			["Daburghcuz|pagle"] = { 5, 7, 4, 982 },
			["Lukehunts|nazgrim"] = { 5, 7, -3, 663 },
			["Abracadabra|nazgrim"] = { 6, 5, 54, 1009 },
			["Methie|pagle"] = { 6, 5, 95, 1033 },
			["Killstrike|immerseus"] = { 5, 5, 39, 990 },
			["Mikaylaa|raden"] = { 6, 4, 25, 916 },
			["Xatica|pagle"] = { 4, 6, -24, 959 },
			["Zurrago|pagle"] = { 1, 9, -8, 500 },
			["Arianagrànde|raden"] = { 4, 5, 21, 900 },
			["Daddypompum|raden"] = { 7, 2, 44, 929 },
			["Nøved|pagle"] = { 2, 7, -10, 677 },
			["Spongeboby|pagle"] = { 7, 2, 26, 923 },
			["Boopthefist|raden"] = { 7, 1, 103, 513 },
			["Moneymay|pagle"] = { 2, 6, -23, 638 },
			["Pisch|arugal-au"] = { 4, 4, -24, 720 },
			["Charleez|nazgrim"] = { 3, 4, -13, 731 },
			["Glinna|raden"] = { 2, 5, -74, 1066 },
			["Hazí|pagle"] = { 2, 5, 10, 782 },
			["Liopleurodon|nazgrim"] = { 3, 4, -5, 1002 },
			["Lukexl|nazgrim"] = { 3, 4, -13, 731 },
			["Michaaeell|pagle"] = { 3, 4, 0, 999 },
			["Romanticide|raden"] = { 5, 2, 106, 685 },
			["Absolutzero|nazgrim"] = { 4, 2, 37, 1128 },
			["Dásh|nazgrim"] = { 3, 3, 8, 663 },
			["Dohrow|pagle"] = { 4, 2, 37, 813 },
			["Drewwd|nazgrim"] = { 2, 4, 0, 989 },
			["Ihuntyourmum|arugal-au"] = { 2, 4, -10, 906 },
			["Mmoöppmmægee|raden"] = { 4, 2, 11, 958 },
			["Phöoba|pagle"] = { 4, 2, 36, 814 },
			["Shìftkey|raden"] = { 2, 4, -20, 886 },
			["Stephblurryz|raden"] = { 4, 2, 36, 662 },
			["Theweave|raden"] = { 4, 2, 1, 987 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 586 },
			["Mistyxo|raden"] = { 3, 2, 4, 837 },
			["Nebupeach|nazgrim"] = { 3, 2, 9, 832 },
			["Annikà|nazgrim"] = { 1, 3, -17, 742 },
			["Apechamp|raden"] = { 2, 2, 12, 1054 },
			["Dankenshroom|lei-shen"] = { 2, 2, 3, 956 },
			["Sponsorz|raden"] = { 2, 2, 16, 1053 },
			["Stitchesx|galakras"] = { 3, 1, 9, 1246 },
			["Artlight|nazgrim"] = { 1, 2, -9, 1066 },
			["Feeldarkness|pagle"] = { 1, 2, 7, 851 },
			["Lavablob|pagle"] = { 0, 3, -11, 1161 },
			["Xatyka|pagle"] = { 3, 0, 26, 930 },
			["Åuditore|raden"] = { 2, 0, 6, 553 },
			["Champlock|raden"] = { 0, 2, -18, 1097 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 752 },
			["Killshot|immerseus"] = { 0, 2, -18, 1054 },
			["Slumpfoo|raden"] = { 2, 0, 30, 721 },
			["Someidiot|raden"] = { 0, 2, -23, 1097 },
			["Statticmw|arugal-au"] = { 1, 1, 0, 834 },
			["Teatable|raden"] = { 2, 0, 11, 997 },
			["Guttaww|raden"] = { 1, 0, 3, 1246 },
			["Jujubeanz|raden"] = { 0, 1, -9, 1122 },
			["Musician|raden"] = { 0, 1, -22, 1066 },
			["Noskillewt|raden"] = { 1, 0, 6, 1246 },
			["Stealurgirl|raden"] = { 0, 1, -22, 1066 },
		},
	},
}

