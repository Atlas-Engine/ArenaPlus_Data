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
	built = 1797703191,
	builtText = "2026-12-19 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 555 },
			["Ginnette|raden"] = { 12, 15, 25, 664 },
			["Dat|raden"] = { 7, 19, -5, 539 },
			["Arianagrànde|raden"] = { 12, 12, 168, 627 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 622 },
			["Pzychoze|lei-shen"] = { 12, 6, 81, 706 },
			["Slumpfoo|raden"] = { 8, 7, -3, 596 },
			["Atreyuz|galakras"] = { 8, 6, 22, 706 },
			["Echodotx|raden"] = { 6, 8, 21, 637 },
			["Bagelcave|nazgrim"] = { 9, 3, 89, 628 },
			["Jumpercablez|raden"] = { 3, 6, -1, 566 },
			["Statticw|arugal-au"] = { 3, 6, -53, 555 },
			["Firegegg|pagle"] = { 0, 8, -37, 629 },
			["Forbes|pagle"] = { 7, 1, 55, 627 },
			["Nebuboom|nazgrim"] = { 1, 7, -7, 526 },
			["Promiseland|immerseus"] = { 0, 8, -94, 630 },
			["Bigdkslams|raden"] = { 5, 2, 12, 596 },
			["Cconsequence|raden"] = { 2, 5, -26, 553 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 526 },
			["Atiko|galakras"] = { 3, 3, -8, 685 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 693 },
			["Lvl|raden"] = { 6, 0, 27, 551 },
			["Onepiecem|pagle"] = { 2, 4, 24, 526 },
			["Euspy|raden"] = { 3, 0, 30, 526 },
			["Kushgodx|raden"] = { 3, 0, 20, 561 },
			["Mekimeij|raden"] = { 2, 1, 5, 693 },
			["Nilio|raden"] = { 2, 1, 26, 718 },
			["Riptdy|raden"] = { 3, 0, 28, 562 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 526 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 706 },
			["Gamßezee|raden"] = { 2, 0, 9, 603 },
			["Boofed|raden"] = { 1, 0, 2, 618 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dominis|lei-shen"] = { 12, 15, 14, 555 },
			["Ginnette|raden"] = { 12, 15, 25, 664 },
			["Bagelcave|nazgrim"] = { 15, 11, 71, 628 },
			["Dat|raden"] = { 7, 19, -5, 539 },
			["Arianagrànde|raden"] = { 12, 12, 168, 627 },
			["Questopresto|nazgrim"] = { 12, 12, 5, 622 },
			["Blinnker|pagle"] = { 16, 6, -7, 726 },
			["Atreyuz|galakras"] = { 9, 11, 5, 706 },
			["Dankenbrew|lei-shen"] = { 9, 11, 5, 737 },
			["Pzychoze|lei-shen"] = { 13, 6, 93, 706 },
			["Cconsequence|raden"] = { 7, 8, -32, 553 },
			["Slumpfoo|raden"] = { 8, 7, -3, 596 },
			["Echodotx|raden"] = { 6, 8, 21, 637 },
			["Longkidneygg|pagle"] = { 6, 8, 129, 768 },
			["Jumpercablez|raden"] = { 5, 8, 19, 566 },
			["Dohrow|pagle"] = { 6, 6, 31, 771 },
			["Phöoba|pagle"] = { 6, 6, 13, 772 },
			["Nebuboom|nazgrim"] = { 4, 7, 5, 526 },
			["Statticw|arugal-au"] = { 3, 6, -53, 555 },
			["Deadlifta|pagle"] = { 4, 4, 13, 756 },
			["Firegegg|pagle"] = { 0, 8, -37, 629 },
			["Forbes|pagle"] = { 7, 1, 55, 627 },
			["Nebupeach|nazgrim"] = { 5, 3, 56, 836 },
			["Plum|raden"] = { 5, 3, 35, 836 },
			["Promiseland|immerseus"] = { 0, 8, -94, 630 },
			["Bigdkslams|raden"] = { 5, 2, 12, 596 },
			["Boofed|raden"] = { 6, 1, -4, 618 },
			["Fingrplay|raden"] = { 4, 3, 71, 733 },
			["Livekirkly|raden"] = { 4, 3, 27, 974 },
			["Nerdster|pagle"] = { 4, 3, 22, 864 },
			["Nurfmedk|raden"] = { 5, 2, -15, 871 },
			["Nurfthemonk|raden"] = { 7, 0, 40, 526 },
			["Reckology|raden"] = { 5, 2, -13, 871 },
			["Strikebike|pagle"] = { 4, 3, 80, 864 },
			["Atiko|galakras"] = { 3, 3, -8, 685 },
			["Dankenshroom|lei-shen"] = { 3, 3, 6, 693 },
			["Laddersavior|pagle"] = { 4, 2, -1, 988 },
			["Lvl|raden"] = { 6, 0, 27, 551 },
			["Onepiecem|pagle"] = { 2, 4, 24, 526 },
			["Damacus|raden"] = { 5, 0, 23, 791 },
			["Qrux|pagle"] = { 5, 0, 23, 789 },
			["Blankisa|raden"] = { 1, 3, -14, 1230 },
			["Nikotina|galakras"] = { 1, 3, -7, 1238 },
			["Orcsamabin|pagle"] = { 2, 2, 15, 729 },
			["Codiplay|pagle"] = { 2, 1, 8, 866 },
			["Daburghcuz|pagle"] = { 3, 0, 14, 1201 },
			["Euspy|raden"] = { 3, 0, 30, 526 },
			["Kushgodx|raden"] = { 3, 0, 20, 561 },
			["Mekimeij|raden"] = { 2, 1, 5, 693 },
			["Nilio|raden"] = { 2, 1, 26, 718 },
			["Reckington|raden"] = { 3, 0, 10, 837 },
			["Riptdy|raden"] = { 3, 0, 28, 562 },
			["Savvy|immerseus"] = { 3, 0, 15, 958 },
			["Shieldzx|lei-shen"] = { 2, 1, 28, 526 },
			["Tortaslayer|raden"] = { 3, 0, 10, 837 },
			["Zappytits|galakras"] = { 3, 0, 25, 1211 },
			["Boltboy|raden"] = { 2, 0, 9, 1019 },
			["Fatmanscoop|raden"] = { 0, 2, -37, 706 },
			["Gamßezee|raden"] = { 2, 0, 9, 603 },
			["Innoofirgize|raden"] = { 2, 0, 6, 957 },
			["Holidayhamii|pagle"] = { 0, 1, -5, 790 },
		},
	},
}

