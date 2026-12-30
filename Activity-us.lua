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
	built = 1798660784,
	builtText = "2026-12-30 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 9, 25, -49, 576 },
			["Questopresto|nazgrim"] = { 9, 12, -28, 439 },
			["Äñtòñçhígûrh|raden"] = { 6, 10, -83, 694 },
			["Virtuoso|raden"] = { 6, 10, -83, 694 },
			["Lunchmeat|nazgrim"] = { 4, 10, -17, 646 },
			["Nebuboom|nazgrim"] = { 5, 9, 42, 478 },
			["Statt|arugal-au"] = { 8, 6, -5, 636 },
			["Djswaglordz|raden"] = { 11, 2, 183, 646 },
			["Zurrago|pagle"] = { 1, 9, -8, 440 },
			["Lukesmash|raden"] = { 7, 2, 34, 521 },
			["Nøved|pagle"] = { 2, 7, -10, 617 },
			["Porkchopx|nazgrim"] = { 7, 2, 31, 523 },
			["Boopthefist|raden"] = { 7, 1, 103, 453 },
			["Moneymay|pagle"] = { 2, 6, -23, 578 },
			["Pisch|arugal-au"] = { 4, 4, -24, 660 },
			["Romanticide|raden"] = { 5, 2, 106, 625 },
			["Dásh|nazgrim"] = { 3, 3, 8, 603 },
			["Lukehunts|nazgrim"] = { 3, 3, 5, 603 },
			["Stephblurryz|raden"] = { 4, 2, 36, 602 },
			["Charleez|nazgrim"] = { 2, 3, -19, 671 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 526 },
			["Lukexl|nazgrim"] = { 2, 3, -19, 671 },
			["Annikà|nazgrim"] = { 1, 3, -17, 682 },
			["Icarryhim|galakras"] = { 3, 0, 32, 693 },
			["Naïlo|galakras"] = { 3, 0, 41, 673 },
			["Åuditore|raden"] = { 2, 0, 6, 493 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 692 },
			["Slumpfoo|raden"] = { 2, 0, 30, 661 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 30, -45, 576 },
			["Äñtòñçhígûrh|raden"] = { 23, 17, -85, 694 },
			["Virtuoso|raden"] = { 23, 17, -85, 694 },
			["Questopresto|nazgrim"] = { 13, 17, -30, 439 },
			["Atreyuz|galakras"] = { 11, 11, 56, 794 },
			["Dankenbrew|lei-shen"] = { 11, 11, 49, 815 },
			["Nebuboom|nazgrim"] = { 6, 14, 38, 478 },
			["Icarryhim|galakras"] = { 9, 9, -15, 693 },
			["Naïlo|galakras"] = { 9, 9, 53, 673 },
			["Maddlexie|pagle"] = { 9, 8, 19, 870 },
			["Saintjuan|raden"] = { 9, 8, -36, 841 },
			["Lunchmeat|nazgrim"] = { 5, 10, -6, 646 },
			["Lukesmash|raden"] = { 10, 4, 38, 521 },
			["Porkchopx|nazgrim"] = { 10, 4, 33, 523 },
			["Statt|arugal-au"] = { 8, 6, -5, 636 },
			["Djswaglordz|raden"] = { 11, 2, 183, 646 },
			["Daburghcuz|pagle"] = { 5, 7, 4, 922 },
			["Lukehunts|nazgrim"] = { 5, 7, -3, 603 },
			["Abracadabra|nazgrim"] = { 6, 5, 54, 948 },
			["Methie|pagle"] = { 6, 5, 95, 973 },
			["Killstrike|immerseus"] = { 5, 5, 39, 930 },
			["Mikaylaa|raden"] = { 6, 4, 25, 855 },
			["Xatica|pagle"] = { 4, 6, -24, 899 },
			["Zurrago|pagle"] = { 1, 9, -8, 440 },
			["Arianagrànde|raden"] = { 4, 5, 21, 840 },
			["Daddypompum|raden"] = { 7, 2, 44, 869 },
			["Nøved|pagle"] = { 2, 7, -10, 617 },
			["Spongeboby|pagle"] = { 7, 2, 26, 863 },
			["Boopthefist|raden"] = { 7, 1, 103, 453 },
			["Moneymay|pagle"] = { 2, 6, -23, 578 },
			["Pisch|arugal-au"] = { 4, 4, -24, 660 },
			["Charleez|nazgrim"] = { 3, 4, -13, 671 },
			["Glinna|raden"] = { 2, 5, -74, 1006 },
			["Hazí|pagle"] = { 2, 5, 10, 722 },
			["Liopleurodon|nazgrim"] = { 3, 4, -5, 942 },
			["Lukexl|nazgrim"] = { 3, 4, -13, 671 },
			["Michaaeell|pagle"] = { 3, 4, 0, 939 },
			["Romanticide|raden"] = { 5, 2, 106, 625 },
			["Absolutzero|nazgrim"] = { 4, 2, 37, 1068 },
			["Dásh|nazgrim"] = { 3, 3, 8, 603 },
			["Dohrow|pagle"] = { 4, 2, 37, 753 },
			["Drewwd|nazgrim"] = { 2, 4, 0, 929 },
			["Ihuntyourmum|arugal-au"] = { 2, 4, -10, 846 },
			["Mmoöppmmægee|raden"] = { 4, 2, 11, 898 },
			["Phöoba|pagle"] = { 4, 2, 36, 753 },
			["Shìftkey|raden"] = { 2, 4, -20, 826 },
			["Stephblurryz|raden"] = { 4, 2, 36, 602 },
			["Theweave|raden"] = { 4, 2, 1, 927 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 526 },
			["Mistyxo|raden"] = { 3, 2, 4, 777 },
			["Nebupeach|nazgrim"] = { 3, 2, 9, 772 },
			["Annikà|nazgrim"] = { 1, 3, -17, 682 },
			["Apechamp|raden"] = { 2, 2, 12, 993 },
			["Dankenshroom|lei-shen"] = { 2, 2, 3, 896 },
			["Sponsorz|raden"] = { 2, 2, 16, 993 },
			["Stitchesx|galakras"] = { 3, 1, 9, 1186 },
			["Artlight|nazgrim"] = { 1, 2, -9, 1006 },
			["Feeldarkness|pagle"] = { 1, 2, 7, 791 },
			["Lavablob|pagle"] = { 0, 3, -11, 1101 },
			["Xatyka|pagle"] = { 3, 0, 26, 870 },
			["Åuditore|raden"] = { 2, 0, 6, 493 },
			["Champlock|raden"] = { 0, 2, -18, 1037 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 692 },
			["Killshot|immerseus"] = { 0, 2, -18, 994 },
			["Slumpfoo|raden"] = { 2, 0, 30, 661 },
			["Someidiot|raden"] = { 0, 2, -23, 1037 },
			["Statticmw|arugal-au"] = { 1, 1, 0, 774 },
			["Teatable|raden"] = { 2, 0, 11, 937 },
			["Guttaww|raden"] = { 1, 0, 3, 1186 },
			["Jujubeanz|raden"] = { 0, 1, -9, 1062 },
			["Musician|raden"] = { 0, 1, -22, 1006 },
			["Noskillewt|raden"] = { 1, 0, 6, 1186 },
			["Stealurgirl|raden"] = { 0, 1, -22, 1006 },
		},
	},
}

