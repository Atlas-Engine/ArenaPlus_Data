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
	built = 1797706789,
	builtText = "2026-12-19 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 5, 16, -5, 599 },
			["Jumpercablez|raden"] = { 3, 6, -1, 626 },
			["Statticw|arugal-au"] = { 3, 6, -53, 615 },
			["Firegegg|pagle"] = { 0, 8, -37, 689 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 586 },
			["Promiseland|immerseus"] = { 0, 8, -94, 690 },
			["Slumpfoo|raden"] = { 5, 3, 20, 656 },
			["Arianagrànde|raden"] = { 2, 5, 6, 687 },
			["Bigdkslams|raden"] = { 5, 2, 12, 656 },
			["Cconsequence|raden"] = { 2, 5, -26, 613 },
			["Echodotx|raden"] = { 3, 4, 4, 697 },
			["Questopresto|nazgrim"] = { 2, 5, -21, 682 },
			["Bagelcave|nazgrim"] = { 5, 1, 55, 688 },
			["Forbes|pagle"] = { 5, 1, 32, 687 },
			["Lvl|raden"] = { 6, 0, 27, 610 },
			["Nurfthemonk|raden"] = { 6, 0, 33, 586 },
			["Onepiecem|pagle"] = { 2, 4, 24, 586 },
			["Dominis|lei-shen"] = { 2, 3, 3, 615 },
			["Euspy|raden"] = { 3, 0, 30, 586 },
			["Kushgodx|raden"] = { 3, 0, 20, 621 },
			["Riptdy|raden"] = { 3, 0, 28, 622 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 586 },
			["Gamßezee|raden"] = { 2, 0, 9, 663 },
			["Boofed|raden"] = { 1, 0, 2, 678 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 615 },
			["Ginnette|raden"] = { 12, 15, 25, 724 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 688 },
			["Dat|raden"] = { 7, 19, -5, 599 },
			["Arianagrànde|raden"] = { 12, 12, 168, 687 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 682 },
			["Blinnker|pagle"] = { 16, 6, -7, 786 },
			["Atreyuz|galakras"] = { 9, 11, 5, 766 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 797 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 766 },
			["Cconsequence|raden"] = { 7, 8, -32, 613 },
			["Slumpfoo|raden"] = { 8, 7, -3, 656 },
			["Echodotx|raden"] = { 6, 8, 21, 697 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 828 },
			["Jumpercablez|raden"] = { 5, 8, 19, 626 },
			["Dohrow|pagle"] = { 6, 6, 31, 831 },
			["Phöoba|pagle"] = { 6, 6, 13, 832 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 586 },
			["Statticw|arugal-au"] = { 3, 6, -53, 615 },
			["Deadlifta|pagle"] = { 4, 4, 13, 816 },
			["Firegegg|pagle"] = { 0, 8, -37, 689 },
			["Forbes|pagle"] = { 7, 1, 55, 687 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 896 },
			["Plum|raden"] = { 5, 3, 35, 896 },
			["Promiseland|immerseus"] = { 0, 8, -94, 690 },
			["Bigdkslams|raden"] = { 5, 2, 12, 656 },
			["Boofed|raden"] = { 6, 1, -4, 678 },
			["Fingrplay|raden"] = { 4, 3, 71, 793 },
			["Livekirkly|raden"] = { 4, 3, 27, 1034 },
			["Nerdster|pagle"] = { 4, 3, 22, 924 },
			["Nurfmedk|raden"] = { 5, 2, -15, 931 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 586 },
			["Reckology|raden"] = { 5, 2, -13, 931 },
			["Strikebike|pagle"] = { 4, 3, 80, 924 },
			["Atiko|galakras"] = { 3, 3, -8, 745 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 753 },
			["Laddersavior|pagle"] = { 4, 2, -1, 1048 },
			["Lvl|raden"] = { 6, 0, 27, 610 },
			["Onepiecem|pagle"] = { 2, 4, 24, 586 },
			["Damacus|raden"] = { 5, 0, 23, 851 },
			["Qrux|pagle"] = { 5, 0, 23, 849 },
			["Blankisa|raden"] = { 1, 3, -14, 1290 },
			["Nikotina|galakras"] = { 1, 3, -7, 1298 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 788 },
			["Codiplay|pagle"] = { 2, 1, 8, 926 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 1261 },
			["Euspy|raden"] = { 3, 0, 30, 586 },
			["Kushgodx|raden"] = { 3, 0, 20, 621 },
			["Mekimeij|raden"] = { 2, 1, 5, 753 },
			["Nilio|raden"] = { 2, 1, 26, 778 },
			["Reckington|raden"] = { 3, 0, 10, 897 },
			["Riptdy|raden"] = { 3, 0, 28, 622 },
			["Savvy|immerseus"] = { 3, 0, 15, 1018 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 586 },
			["Tortaslayer|raden"] = { 3, 0, 10, 897 },
			["Zappytits|galakras"] = { 3, 0, 25, 1271 },
			["Boltboy|raden"] = { 2, 0, 9, 1079 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 766 },
			["Gamßezee|raden"] = { 2, 0, 9, 663 },
			["Innoofirgize|raden"] = { 2, 0, 6, 1017 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 850 },
		},
	},
}

