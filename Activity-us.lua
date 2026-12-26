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
	built = 1798311585,
	builtText = "2026-12-26 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Aarôn|raden"] = { 1, 0, 3, 166 },
			["Çøld|pagle"] = { 1, 0, 15, 165 },
			["Crossottar|pagle"] = { 0, 1, -2, 141 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 4, 3, 31, 141 },
			["Katterinna|raden"] = { 5, 2, 96, 199 },
			["Aarôn|raden"] = { 1, 0, 3, 166 },
			["Çøld|pagle"] = { 1, 0, 15, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 11, 37, 702 },
			["Reckula|raden"] = { 7, 4, 60, 681 },
			["Cconsequence|raden"] = { 9, 1, 55, 606 },
			["Statt|arugal-au"] = { 9, 1, 29, 607 },
			["Atiko|galakras"] = { 3, 6, -34, 608 },
			["Fngrplay|galakras"] = { 3, 6, -18, 607 },
			["Crossottar|pagle"] = { 5, 3, 42, 141 },
			["Dohrow|pagle"] = { 1, 7, -52, 592 },
			["Phöoba|pagle"] = { 1, 7, -62, 594 },
			["Katterinna|raden"] = { 5, 2, 96, 199 },
			["Miposhká|lei-shen"] = { 3, 4, 30, 633 },
			["Totemzz|immerseus"] = { 3, 4, 61, 623 },
			["Scarykitty|raden"] = { 4, 2, -38, 685 },
			["Icarryhim|galakras"] = { 2, 2, -11, 681 },
			["Naïlo|galakras"] = { 2, 2, 39, 681 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 431 },
			["Piratepete|raden"] = { 2, 1, 21, 681 },
			["Aarôn|raden"] = { 1, 0, 3, 166 },
			["Çøld|pagle"] = { 1, 0, 15, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Miposhká|lei-shen"] = { 6, 18, 63, 633 },
			["Crossottar|pagle"] = { 12, 11, 139, 141 },
			["Roaches|raden"] = { 12, 11, 37, 702 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 881 },
			["Charleez|nazgrim"] = { 12, 6, 53, 753 },
			["Haileyy|raden"] = { 9, 9, 90, 936 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 754 },
			["Guttaww|raden"] = { 9, 8, 180, 1040 },
			["Saintarmor|pagle"] = { 8, 7, -23, 1248 },
			["Dankenelf|pagle"] = { 3, 10, -35, 936 },
			["Mistyxo|raden"] = { 9, 4, 20, 941 },
			["Totemzz|immerseus"] = { 3, 9, 61, 623 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 957 },
			["Naïlo|galakras"] = { 5, 6, 88, 681 },
			["Reckula|raden"] = { 7, 4, 60, 681 },
			["Cconsequence|raden"] = { 9, 1, 55, 606 },
			["Statt|arugal-au"] = { 9, 1, 29, 607 },
			["Atiko|galakras"] = { 3, 6, -34, 608 },
			["Atreyuz|galakras"] = { 4, 5, 2, 773 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 784 },
			["Fngrplay|galakras"] = { 3, 6, -18, 607 },
			["Djswaglordz|raden"] = { 7, 1, 134, 767 },
			["Dohrow|pagle"] = { 1, 7, -52, 592 },
			["Jivara|pagle"] = { 4, 4, -15, 845 },
			["Phöoba|pagle"] = { 1, 7, -62, 594 },
			["Scarykitty|raden"] = { 6, 2, -28, 685 },
			["Annikà|nazgrim"] = { 0, 7, -43, 724 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 856 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 721 },
			["Katterinna|raden"] = { 5, 2, 96, 199 },
			["Dörsil|pagle"] = { 3, 3, 58, 844 },
			["Piratepete|raden"] = { 5, 1, 55, 681 },
			["Sandbunny|pagle"] = { 5, 1, 19, 831 },
			["Doorsil|galakras"] = { 4, 1, 15, 900 },
			["Ggegorg|pagle"] = { 0, 5, 0, 896 },
			["Nerdster|pagle"] = { 3, 2, 19, 1296 },
			["Nilio|raden"] = { 4, 1, 8, 900 },
			["Aarôn|raden"] = { 3, 1, -5, 166 },
			["Çøld|pagle"] = { 3, 1, 48, 165 },
			["Creamx|raden"] = { 2, 2, 2, 871 },
			["Dankorbs|pagle"] = { 4, 0, 24, 1296 },
			["Icarryhim|galakras"] = { 2, 2, -11, 681 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 871 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 869 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 431 },
			["Zappytits|galakras"] = { 3, 1, 24, 1331 },
			["Tamerac|raden"] = { 2, 1, -6, 993 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 1258 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 977 },
			["Pridice|raden"] = { 0, 2, 0, 984 },
			["Superheal|nazgrim"] = { 0, 2, -10, 1125 },
			["Theweave|raden"] = { 2, 0, 20, 977 },
			["Carnilumen|pagle"] = { 0, 1, -6, 936 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 1145 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 1309 },
			["Drgspit|pagle"] = { 0, 1, -5, 975 },
			["Jackelinc|pagle"] = { 0, 1, -9, 1175 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 1156 },
			["Shanktits|galakras"] = { 0, 1, -3, 1296 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 1296 },
		},
	},
}

