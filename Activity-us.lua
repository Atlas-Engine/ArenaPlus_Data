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
	built = 1797710389,
	builtText = "2026-12-19 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Jumpercablez|raden"] = { 4, 1, 33, 25 },
			["Electabuzz|raden"] = { 2, 1, -2, 22 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jumpercablez|raden"] = { 4, 1, 33, 25 },
			["Electabuzz|raden"] = { 2, 1, -2, 22 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jumpercablez|raden"] = { 4, 1, 33, 25 },
			["Electabuzz|raden"] = { 2, 1, -2, 22 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dat|raden"] = { 5, 16, -5, 659 },
			["Jumpercablez|raden"] = { 7, 7, 32, 25 },
			["Statticw|arugal-au"] = { 3, 6, -53, 675 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 646 },
			["Slumpfoo|raden"] = { 5, 3, 20, 716 },
			["Bigdkslams|raden"] = { 5, 2, 12, 716 },
			["Cconsequence|raden"] = { 2, 5, -26, 673 },
			["Lvl|raden"] = { 6, 0, 27, 670 },
			["Nurfthemonk|raden"] = { 6, 0, 33, 646 },
			["Onepiecem|pagle"] = { 2, 4, 24, 646 },
			["Dominis|lei-shen"] = { 2, 3, 3, 675 },
			["Electabuzz|raden"] = { 2, 1, -2, 22 },
			["Euspy|raden"] = { 3, 0, 30, 646 },
			["Kushgodx|raden"] = { 3, 0, 20, 681 },
			["Riptdy|raden"] = { 3, 0, 28, 682 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 646 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 675 },
			["Ginnette|raden"] = { 12, 15, 25, 784 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 748 },
			["Dat|raden"] = { 7, 19, -5, 659 },
			["Arianagrànde|raden"] = { 12, 12, 168, 747 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 742 },
			["Blinnker|pagle"] = { 16, 6, -7, 846 },
			["Atreyuz|galakras"] = { 9, 11, 5, 826 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 857 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 826 },
			["Jumpercablez|raden"] = { 9, 9, 52, 25 },
			["Cconsequence|raden"] = { 7, 8, -32, 673 },
			["Slumpfoo|raden"] = { 8, 7, -3, 716 },
			["Echodotx|raden"] = { 6, 8, 21, 757 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 888 },
			["Dohrow|pagle"] = { 6, 6, 31, 891 },
			["Phöoba|pagle"] = { 6, 6, 13, 892 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 646 },
			["Statticw|arugal-au"] = { 3, 6, -53, 675 },
			["Deadlifta|pagle"] = { 4, 4, 13, 876 },
			["Firegegg|pagle"] = { 0, 8, -37, 749 },
			["Forbes|pagle"] = { 7, 1, 55, 747 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 956 },
			["Plum|raden"] = { 5, 3, 35, 956 },
			["Promiseland|immerseus"] = { 0, 8, -94, 750 },
			["Bigdkslams|raden"] = { 5, 2, 12, 716 },
			["Boofed|raden"] = { 6, 1, -4, 738 },
			["Fingrplay|raden"] = { 4, 3, 71, 853 },
			["Livekirkly|raden"] = { 4, 3, 27, 1094 },
			["Nerdster|pagle"] = { 4, 3, 22, 984 },
			["Nurfmedk|raden"] = { 5, 2, -15, 991 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 646 },
			["Reckology|raden"] = { 5, 2, -13, 991 },
			["Strikebike|pagle"] = { 4, 3, 80, 984 },
			["Atiko|galakras"] = { 3, 3, -8, 805 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 813 },
			["Laddersavior|pagle"] = { 4, 2, -1, 1108 },
			["Lvl|raden"] = { 6, 0, 27, 670 },
			["Onepiecem|pagle"] = { 2, 4, 24, 646 },
			["Damacus|raden"] = { 5, 0, 23, 911 },
			["Qrux|pagle"] = { 5, 0, 23, 909 },
			["Blankisa|raden"] = { 1, 3, -14, 1350 },
			["Nikotina|galakras"] = { 1, 3, -7, 1358 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 848 },
			["Codiplay|pagle"] = { 2, 1, 8, 986 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 1321 },
			["Electabuzz|raden"] = { 2, 1, -2, 22 },
			["Euspy|raden"] = { 3, 0, 30, 646 },
			["Kushgodx|raden"] = { 3, 0, 20, 681 },
			["Mekimeij|raden"] = { 2, 1, 5, 813 },
			["Nilio|raden"] = { 2, 1, 26, 838 },
			["Reckington|raden"] = { 3, 0, 10, 957 },
			["Riptdy|raden"] = { 3, 0, 28, 682 },
			["Savvy|immerseus"] = { 3, 0, 15, 1078 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 646 },
			["Tortaslayer|raden"] = { 3, 0, 10, 957 },
			["Zappytits|galakras"] = { 3, 0, 25, 1331 },
			["Boltboy|raden"] = { 2, 0, 9, 1139 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 826 },
			["Gamßezee|raden"] = { 2, 0, 9, 723 },
			["Innoofirgize|raden"] = { 2, 0, 6, 1077 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 910 },
		},
	},
}

