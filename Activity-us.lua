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
	built = 1798657192,
	builtText = "2026-12-30 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 9, 25, -49, 516 },
			["Questopresto|nazgrim"] = { 9, 12, -28, 379 },
			["Äñtòñçhígûrh|raden"] = { 6, 10, -83, 634 },
			["Virtuoso|raden"] = { 6, 10, -83, 634 },
			["Lunchmeat|nazgrim"] = { 4, 10, -17, 586 },
			["Nebuboom|nazgrim"] = { 5, 9, 42, 418 },
			["Statt|arugal-au"] = { 8, 6, -5, 576 },
			["Djswaglordz|raden"] = { 11, 2, 183, 586 },
			["Zurrago|pagle"] = { 1, 9, -8, 380 },
			["Lukesmash|raden"] = { 7, 2, 34, 461 },
			["Nøved|pagle"] = { 2, 7, -10, 557 },
			["Porkchopx|nazgrim"] = { 7, 2, 31, 463 },
			["Boopthefist|raden"] = { 7, 1, 103, 393 },
			["Moneymay|pagle"] = { 2, 6, -23, 518 },
			["Pisch|arugal-au"] = { 4, 4, -24, 601 },
			["Romanticide|raden"] = { 5, 2, 106, 565 },
			["Dásh|nazgrim"] = { 3, 3, 8, 543 },
			["Dohrow|pagle"] = { 4, 2, 37, 693 },
			["Lukehunts|nazgrim"] = { 3, 3, 5, 543 },
			["Phöoba|pagle"] = { 4, 2, 36, 694 },
			["Stephblurryz|raden"] = { 4, 2, 36, 542 },
			["Charleez|nazgrim"] = { 2, 3, -19, 611 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 466 },
			["Lukexl|nazgrim"] = { 2, 3, -19, 611 },
			["Mistyxo|raden"] = { 3, 2, 4, 717 },
			["Nebupeach|nazgrim"] = { 3, 2, 9, 712 },
			["Annikà|nazgrim"] = { 1, 3, -17, 622 },
			["Hazí|pagle"] = { 1, 3, 2, 662 },
			["Icarryhim|galakras"] = { 3, 0, 32, 633 },
			["Naïlo|galakras"] = { 3, 0, 41, 613 },
			["Åuditore|raden"] = { 2, 0, 6, 433 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 632 },
			["Slumpfoo|raden"] = { 2, 0, 30, 601 },
			["Statticmw|arugal-au"] = { 1, 1, 0, 714 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 30, -45, 516 },
			["Äñtòñçhígûrh|raden"] = { 23, 17, -85, 634 },
			["Virtuoso|raden"] = { 23, 17, -85, 634 },
			["Questopresto|nazgrim"] = { 13, 17, -30, 379 },
			["Atreyuz|galakras"] = { 11, 11, 56, 734 },
			["Dankenbrew|lei-shen"] = { 11, 11, 49, 755 },
			["Nebuboom|nazgrim"] = { 6, 14, 38, 418 },
			["Icarryhim|galakras"] = { 9, 9, -15, 633 },
			["Naïlo|galakras"] = { 9, 9, 53, 613 },
			["Maddlexie|pagle"] = { 9, 8, 19, 810 },
			["Saintjuan|raden"] = { 9, 8, -36, 781 },
			["Lunchmeat|nazgrim"] = { 5, 10, -6, 586 },
			["Lukesmash|raden"] = { 10, 4, 38, 461 },
			["Porkchopx|nazgrim"] = { 10, 4, 33, 463 },
			["Statt|arugal-au"] = { 8, 6, -5, 576 },
			["Djswaglordz|raden"] = { 11, 2, 183, 586 },
			["Daburghcuz|pagle"] = { 5, 7, 4, 862 },
			["Lukehunts|nazgrim"] = { 5, 7, -3, 543 },
			["Abracadabra|nazgrim"] = { 6, 5, 54, 889 },
			["Methie|pagle"] = { 6, 5, 95, 913 },
			["Killstrike|immerseus"] = { 5, 5, 39, 871 },
			["Mikaylaa|raden"] = { 6, 4, 25, 796 },
			["Xatica|pagle"] = { 4, 6, -24, 839 },
			["Zurrago|pagle"] = { 1, 9, -8, 380 },
			["Arianagrànde|raden"] = { 4, 5, 21, 780 },
			["Daddypompum|raden"] = { 7, 2, 44, 809 },
			["Nøved|pagle"] = { 2, 7, -10, 557 },
			["Spongeboby|pagle"] = { 7, 2, 26, 803 },
			["Boopthefist|raden"] = { 7, 1, 103, 393 },
			["Moneymay|pagle"] = { 2, 6, -23, 518 },
			["Pisch|arugal-au"] = { 4, 4, -24, 601 },
			["Charleez|nazgrim"] = { 3, 4, -13, 611 },
			["Glinna|raden"] = { 2, 5, -74, 946 },
			["Hazí|pagle"] = { 2, 5, 10, 662 },
			["Liopleurodon|nazgrim"] = { 3, 4, -5, 883 },
			["Lukexl|nazgrim"] = { 3, 4, -13, 611 },
			["Michaaeell|pagle"] = { 3, 4, 0, 879 },
			["Romanticide|raden"] = { 5, 2, 106, 565 },
			["Absolutzero|nazgrim"] = { 4, 2, 37, 1009 },
			["Dásh|nazgrim"] = { 3, 3, 8, 543 },
			["Dohrow|pagle"] = { 4, 2, 37, 693 },
			["Drewwd|nazgrim"] = { 2, 4, 0, 869 },
			["Ihuntyourmum|arugal-au"] = { 2, 4, -10, 786 },
			["Mmoöppmmægee|raden"] = { 4, 2, 11, 839 },
			["Phöoba|pagle"] = { 4, 2, 36, 694 },
			["Shìftkey|raden"] = { 2, 4, -20, 766 },
			["Stephblurryz|raden"] = { 4, 2, 36, 542 },
			["Theweave|raden"] = { 4, 2, 1, 867 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 466 },
			["Mistyxo|raden"] = { 3, 2, 4, 717 },
			["Nebupeach|nazgrim"] = { 3, 2, 9, 712 },
			["Annikà|nazgrim"] = { 1, 3, -17, 622 },
			["Apechamp|raden"] = { 2, 2, 12, 934 },
			["Dankenshroom|lei-shen"] = { 2, 2, 3, 836 },
			["Sponsorz|raden"] = { 2, 2, 16, 933 },
			["Stitchesx|galakras"] = { 3, 1, 9, 1126 },
			["Artlight|nazgrim"] = { 1, 2, -9, 946 },
			["Feeldarkness|pagle"] = { 1, 2, 7, 731 },
			["Lavablob|pagle"] = { 0, 3, -11, 1041 },
			["Xatyka|pagle"] = { 3, 0, 26, 810 },
			["Åuditore|raden"] = { 2, 0, 6, 433 },
			["Champlock|raden"] = { 0, 2, -18, 977 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 632 },
			["Killshot|immerseus"] = { 0, 2, -18, 934 },
			["Slumpfoo|raden"] = { 2, 0, 30, 601 },
			["Someidiot|raden"] = { 0, 2, -23, 977 },
			["Statticmw|arugal-au"] = { 1, 1, 0, 714 },
			["Teatable|raden"] = { 2, 0, 11, 877 },
			["Guttaww|raden"] = { 1, 0, 3, 1126 },
			["Jujubeanz|raden"] = { 0, 1, -9, 1002 },
			["Musician|raden"] = { 0, 1, -22, 946 },
			["Noskillewt|raden"] = { 1, 0, 6, 1126 },
			["Stealurgirl|raden"] = { 0, 1, -22, 946 },
		},
	},
}

