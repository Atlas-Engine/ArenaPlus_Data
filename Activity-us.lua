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
	built = 1798653585,
	builtText = "2026-12-30 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Zurrago|pagle"] = { 1, 9, -8, 320 },
			["Boopthefist|raden"] = { 7, 1, 103, 333 },
			["Nebuboom|nazgrim"] = { 1, 7, 3, 358 },
			["Questopresto|nazgrim"] = { 0, 2, -19, 319 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 30, -45, 456 },
			["Äñtòñçhígûrh|raden"] = { 17, 15, -55, 574 },
			["Virtuoso|raden"] = { 17, 15, -55, 574 },
			["Questopresto|nazgrim"] = { 13, 17, -30, 319 },
			["Lukesmash|raden"] = { 10, 4, 38, 401 },
			["Lunchmeat|nazgrim"] = { 4, 10, -17, 526 },
			["Naïlo|galakras"] = { 8, 6, 68, 553 },
			["Nebuboom|nazgrim"] = { 5, 9, 42, 358 },
			["Statt|arugal-au"] = { 8, 6, -5, 516 },
			["Djswaglordz|raden"] = { 11, 2, 183, 526 },
			["Zurrago|pagle"] = { 1, 9, -8, 320 },
			["Arianagrànde|raden"] = { 4, 5, 21, 720 },
			["Nøved|pagle"] = { 2, 7, -10, 497 },
			["Porkchopx|nazgrim"] = { 7, 2, 31, 403 },
			["Boopthefist|raden"] = { 7, 1, 103, 333 },
			["Icarryhim|galakras"] = { 5, 3, 23, 573 },
			["Moneymay|pagle"] = { 2, 6, -23, 458 },
			["Pisch|arugal-au"] = { 4, 4, -24, 540 },
			["Atreyuz|galakras"] = { 3, 4, 0, 674 },
			["Dankenbrew|lei-shen"] = { 3, 4, -2, 695 },
			["Romanticide|raden"] = { 5, 2, 106, 505 },
			["Dásh|nazgrim"] = { 3, 3, 8, 483 },
			["Dohrow|pagle"] = { 4, 2, 37, 633 },
			["Lukehunts|nazgrim"] = { 3, 3, 5, 483 },
			["Phöoba|pagle"] = { 4, 2, 36, 634 },
			["Stephblurryz|raden"] = { 4, 2, 36, 482 },
			["Charleez|nazgrim"] = { 2, 3, -19, 551 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 406 },
			["Lukexl|nazgrim"] = { 2, 3, -19, 551 },
			["Mistyxo|raden"] = { 3, 2, 4, 657 },
			["Nebupeach|nazgrim"] = { 3, 2, 9, 652 },
			["Annikà|nazgrim"] = { 1, 3, -17, 562 },
			["Hazí|pagle"] = { 1, 3, 2, 602 },
			["Feeldarkness|pagle"] = { 1, 2, 7, 671 },
			["Åuditore|raden"] = { 2, 0, 6, 373 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 572 },
			["Slumpfoo|raden"] = { 2, 0, 30, 541 },
			["Statticmw|arugal-au"] = { 1, 1, 0, 654 },
			["Shìftkey|raden"] = { 0, 1, -14, 706 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zuragoo|pagle"] = { 12, 30, -45, 456 },
			["Äñtòñçhígûrh|raden"] = { 23, 17, -85, 574 },
			["Virtuoso|raden"] = { 23, 17, -85, 574 },
			["Questopresto|nazgrim"] = { 13, 17, -30, 319 },
			["Atreyuz|galakras"] = { 11, 11, 56, 674 },
			["Dankenbrew|lei-shen"] = { 11, 11, 49, 695 },
			["Nebuboom|nazgrim"] = { 6, 14, 38, 358 },
			["Icarryhim|galakras"] = { 9, 9, -15, 573 },
			["Naïlo|galakras"] = { 9, 9, 53, 553 },
			["Maddlexie|pagle"] = { 9, 8, 19, 750 },
			["Saintjuan|raden"] = { 9, 8, -36, 721 },
			["Lunchmeat|nazgrim"] = { 5, 10, -6, 526 },
			["Lukesmash|raden"] = { 10, 4, 38, 401 },
			["Porkchopx|nazgrim"] = { 10, 4, 33, 403 },
			["Statt|arugal-au"] = { 8, 6, -5, 516 },
			["Djswaglordz|raden"] = { 11, 2, 183, 526 },
			["Daburghcuz|pagle"] = { 5, 7, 4, 802 },
			["Lukehunts|nazgrim"] = { 5, 7, -3, 483 },
			["Abracadabra|nazgrim"] = { 6, 5, 54, 828 },
			["Methie|pagle"] = { 6, 5, 95, 853 },
			["Killstrike|immerseus"] = { 5, 5, 39, 810 },
			["Mikaylaa|raden"] = { 6, 4, 25, 735 },
			["Xatica|pagle"] = { 4, 6, -24, 779 },
			["Zurrago|pagle"] = { 1, 9, -8, 320 },
			["Arianagrànde|raden"] = { 4, 5, 21, 720 },
			["Daddypompum|raden"] = { 7, 2, 44, 749 },
			["Nøved|pagle"] = { 2, 7, -10, 497 },
			["Spongeboby|pagle"] = { 7, 2, 26, 743 },
			["Boopthefist|raden"] = { 7, 1, 103, 333 },
			["Moneymay|pagle"] = { 2, 6, -23, 458 },
			["Pisch|arugal-au"] = { 4, 4, -24, 540 },
			["Charleez|nazgrim"] = { 3, 4, -13, 551 },
			["Glinna|raden"] = { 2, 5, -74, 886 },
			["Hazí|pagle"] = { 2, 5, 10, 602 },
			["Liopleurodon|nazgrim"] = { 3, 4, -5, 822 },
			["Lukexl|nazgrim"] = { 3, 4, -13, 551 },
			["Michaaeell|pagle"] = { 3, 4, 0, 819 },
			["Romanticide|raden"] = { 5, 2, 106, 505 },
			["Absolutzero|nazgrim"] = { 4, 2, 37, 948 },
			["Dásh|nazgrim"] = { 3, 3, 8, 483 },
			["Dohrow|pagle"] = { 4, 2, 37, 633 },
			["Drewwd|nazgrim"] = { 2, 4, 0, 809 },
			["Ihuntyourmum|arugal-au"] = { 2, 4, -10, 726 },
			["Mmoöppmmægee|raden"] = { 4, 2, 11, 778 },
			["Phöoba|pagle"] = { 4, 2, 36, 634 },
			["Shìftkey|raden"] = { 2, 4, -20, 706 },
			["Stephblurryz|raden"] = { 4, 2, 36, 482 },
			["Theweave|raden"] = { 4, 2, 1, 807 },
			["Gigasimpx|pagle"] = { 1, 4, -15, 406 },
			["Mistyxo|raden"] = { 3, 2, 4, 657 },
			["Nebupeach|nazgrim"] = { 3, 2, 9, 652 },
			["Annikà|nazgrim"] = { 1, 3, -17, 562 },
			["Apechamp|raden"] = { 2, 2, 12, 873 },
			["Dankenshroom|lei-shen"] = { 2, 2, 3, 776 },
			["Sponsorz|raden"] = { 2, 2, 16, 873 },
			["Stitchesx|galakras"] = { 3, 1, 9, 1066 },
			["Artlight|nazgrim"] = { 1, 2, -9, 886 },
			["Feeldarkness|pagle"] = { 1, 2, 7, 671 },
			["Lavablob|pagle"] = { 0, 3, -11, 981 },
			["Xatyka|pagle"] = { 3, 0, 26, 750 },
			["Åuditore|raden"] = { 2, 0, 6, 373 },
			["Champlock|raden"] = { 0, 2, -18, 917 },
			["Fatmanscoop|raden"] = { 2, 0, 21, 572 },
			["Killshot|immerseus"] = { 0, 2, -18, 874 },
			["Slumpfoo|raden"] = { 2, 0, 30, 541 },
			["Someidiot|raden"] = { 0, 2, -23, 917 },
			["Statticmw|arugal-au"] = { 1, 1, 0, 654 },
			["Teatable|raden"] = { 2, 0, 11, 817 },
			["Guttaww|raden"] = { 1, 0, 3, 1066 },
			["Jujubeanz|raden"] = { 0, 1, -9, 942 },
			["Musician|raden"] = { 0, 1, -22, 886 },
			["Noskillewt|raden"] = { 1, 0, 6, 1066 },
			["Stealurgirl|raden"] = { 0, 1, -22, 886 },
		},
	},
}

