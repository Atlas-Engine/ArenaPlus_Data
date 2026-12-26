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
	built = 1798307984,
	builtText = "2026-12-26 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Aarôn|raden"] = { 1, 0, 3, 106 },
			["Çøld|pagle"] = { 1, 0, 15, 105 },
			["Crossottar|pagle"] = { 0, 1, -2, 81 },
			["Katterinna|raden"] = { 0, 1, 0, 139 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 4, 3, 31, 81 },
			["Katterinna|raden"] = { 5, 2, 96, 139 },
			["Aarôn|raden"] = { 1, 0, 3, 106 },
			["Çøld|pagle"] = { 1, 0, 15, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Roaches|raden"] = { 12, 11, 37, 642 },
			["Charleez|nazgrim"] = { 7, 6, 19, 693 },
			["Lukexl|nazgrim"] = { 7, 6, 27, 694 },
			["Reckula|raden"] = { 7, 4, 60, 621 },
			["Cconsequence|raden"] = { 9, 1, 55, 546 },
			["Statt|arugal-au"] = { 9, 1, 29, 547 },
			["Atiko|galakras"] = { 3, 6, -34, 548 },
			["Atreyuz|galakras"] = { 4, 5, 2, 713 },
			["Fngrplay|galakras"] = { 3, 6, -18, 547 },
			["Crossottar|pagle"] = { 5, 3, 42, 81 },
			["Djswaglordz|raden"] = { 7, 1, 134, 707 },
			["Dohrow|pagle"] = { 1, 7, -52, 532 },
			["Phöoba|pagle"] = { 1, 7, -62, 534 },
			["Annikà|nazgrim"] = { 0, 7, -43, 664 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 661 },
			["Katterinna|raden"] = { 5, 2, 96, 139 },
			["Miposhká|lei-shen"] = { 3, 4, 30, 573 },
			["Totemzz|immerseus"] = { 3, 4, 61, 563 },
			["Naïlo|galakras"] = { 2, 4, 39, 621 },
			["Scarykitty|raden"] = { 4, 2, -38, 625 },
			["Icarryhim|galakras"] = { 2, 2, -11, 621 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 371 },
			["Piratepete|raden"] = { 2, 1, 21, 621 },
			["Aarôn|raden"] = { 1, 0, 3, 106 },
			["Çøld|pagle"] = { 1, 0, 15, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Crossottar|pagle"] = { 25, 22, 283, 81 },
			["Miposhká|lei-shen"] = { 6, 18, 63, 573 },
			["Roaches|raden"] = { 12, 11, 37, 642 },
			["Feeldarkness|pagle"] = { 5, 14, 86, 821 },
			["Charleez|nazgrim"] = { 12, 6, 53, 693 },
			["Haileyy|raden"] = { 9, 9, 90, 876 },
			["Lukexl|nazgrim"] = { 12, 6, 64, 694 },
			["Guttaww|raden"] = { 9, 8, 180, 980 },
			["Saintarmor|pagle"] = { 8, 7, -23, 1188 },
			["Dankenelf|pagle"] = { 3, 10, -35, 876 },
			["Mistyxo|raden"] = { 9, 4, 20, 881 },
			["Totemzz|immerseus"] = { 3, 9, 61, 563 },
			["Bagelcave|nazgrim"] = { 8, 3, 23, 897 },
			["Naïlo|galakras"] = { 5, 6, 88, 621 },
			["Reckula|raden"] = { 7, 4, 60, 621 },
			["Cconsequence|raden"] = { 9, 1, 55, 546 },
			["Statt|arugal-au"] = { 9, 1, 29, 547 },
			["Atiko|galakras"] = { 3, 6, -34, 548 },
			["Atreyuz|galakras"] = { 4, 5, 2, 713 },
			["Dankenbrew|lei-shen"] = { 4, 5, 0, 724 },
			["Fngrplay|galakras"] = { 3, 6, -18, 547 },
			["Djswaglordz|raden"] = { 7, 1, 134, 707 },
			["Dohrow|pagle"] = { 1, 7, -52, 532 },
			["Jivara|pagle"] = { 4, 4, -15, 785 },
			["Phöoba|pagle"] = { 1, 7, -62, 534 },
			["Scarykitty|raden"] = { 6, 2, -28, 625 },
			["Annikà|nazgrim"] = { 0, 7, -43, 664 },
			["Dankshots|lei-shen"] = { 3, 4, -2, 796 },
			["Fíngerplay|galakras"] = { 0, 7, -25, 661 },
			["Katterinna|raden"] = { 5, 2, 96, 139 },
			["Dörsil|pagle"] = { 3, 3, 58, 784 },
			["Piratepete|raden"] = { 5, 1, 55, 621 },
			["Sandbunny|pagle"] = { 5, 1, 19, 771 },
			["Doorsil|galakras"] = { 4, 1, 15, 840 },
			["Ggegorg|pagle"] = { 0, 5, 0, 836 },
			["Nerdster|pagle"] = { 3, 2, 19, 1236 },
			["Nilio|raden"] = { 4, 1, 8, 840 },
			["Aarôn|raden"] = { 3, 1, -5, 106 },
			["Çøld|pagle"] = { 3, 1, 48, 105 },
			["Creamx|raden"] = { 2, 2, 2, 811 },
			["Dankorbs|pagle"] = { 4, 0, 24, 1236 },
			["Icarryhim|galakras"] = { 2, 2, -11, 621 },
			["Juicedaddy|pagle"] = { 2, 2, -3, 811 },
			["Lockinfuhnga|galakras"] = { 1, 3, 0, 809 },
			["Richhomiemoj|raden"] = { 0, 4, 0, 371 },
			["Zappytits|galakras"] = { 3, 1, 24, 1271 },
			["Tamerac|raden"] = { 2, 1, -6, 933 },
			["Absolutzero|nazgrim"] = { 2, 0, 13, 1198 },
			["Mmoöppmmægee|raden"] = { 2, 0, 22, 917 },
			["Pridice|raden"] = { 0, 2, 0, 924 },
			["Superheal|nazgrim"] = { 0, 2, -10, 1065 },
			["Theweave|raden"] = { 2, 0, 20, 917 },
			["Carnilumen|pagle"] = { 0, 1, -6, 876 },
			["Cybrooke|lei-shen"] = { 0, 1, 0, 1085 },
			["Daburghcuz|pagle"] = { 1, 0, 11, 1249 },
			["Drgspit|pagle"] = { 0, 1, -5, 915 },
			["Jackelinc|pagle"] = { 0, 1, -9, 1115 },
			["Mythologic|nazgrim"] = { 1, 0, 10, 1096 },
			["Shanktits|galakras"] = { 0, 1, -3, 1236 },
			["Yerbastian|nazgrim"] = { 1, 0, 3, 1236 },
		},
	},
}

