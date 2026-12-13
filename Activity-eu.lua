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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1797156024,
	builtText = "2026-12-13 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 107 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 107 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 107 },
			["Mud|garalon"] = { 17, 0, 321, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 107 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 107 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 107 },
			["Mud|garalon"] = { 17, 0, 321, 107 },
			["Soup|garalon"] = { 1, 3, 18, 228 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 246 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 107 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 107 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 107 },
			["Frannkytv|shekzeer"] = { 8, 9, 63, 671 },
			["Mud|garalon"] = { 17, 0, 321, 107 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 671 },
			["ßonnießlue|shekzeer"] = { 14, 2, 31, 623 },
			["Yhwatch|shekzeer"] = { 14, 2, 38, 621 },
			["Ivonsa|garalon"] = { 7, 7, 11, 664 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 560 },
			["Beastfella|garalon"] = { 5, 8, 10, 592 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 682 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 682 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 550 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 600 },
			["Dardanët|mirage-raceway"] = { 3, 4, 4, 647 },
			["Karnex|shekzeer"] = { 2, 5, -31, 467 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 626 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 663 },
			["Madaurmada|shekzeer"] = { 3, 3, -7, 647 },
			["Commitment|shekzeer"] = { 0, 4, -40, 710 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 667 },
			["Soup|garalon"] = { 1, 3, 18, 228 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 647 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 647 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 647 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 246 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 7, 43, 133, 107 },
			["Nutellawarr|gehennas"] = { 7, 43, 133, 107 },
			["Ivonsa|garalon"] = { 13, 13, -1, 664 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 107 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 671 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 742 },
			["Mud|garalon"] = { 17, 0, 321, 107 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 671 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 623 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 621 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 647 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 560 },
			["Beastfella|garalon"] = { 5, 8, 10, 592 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 647 },
			["Syncix|everlook"] = { 9, 4, 57, 770 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 682 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 682 },
			["Karnex|shekzeer"] = { 2, 8, -73, 467 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 550 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 600 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 626 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 827 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 663 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 764 },
			["Conservé|shekzeer"] = { 1, 5, -23, 778 },
			["Flárin|shekzeer"] = { 4, 2, -10, 763 },
			["Kostez|shekzeer"] = { 5, 1, 27, 854 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 855 },
			["Zabir|everlook"] = { 1, 5, -28, 779 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 944 },
			["Lemurians|garalon"] = { 2, 3, 9, 932 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 934 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 932 },
			["Alesant|shekzeer"] = { 3, 1, 46, 746 },
			["Betix|shekzeer"] = { 0, 4, -12, 930 },
			["Commitment|shekzeer"] = { 0, 4, -40, 710 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 743 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 667 },
			["Soup|garalon"] = { 1, 3, 18, 228 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 647 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 762 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 756 },
			["Orestis|norushen"] = { 0, 3, -13, 877 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 837 },
			["Tenex|norushen"] = { 0, 3, -17, 852 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 985 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 647 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 827 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 855 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 827 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 757 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 647 },
			["Satåna|garalon"] = { 2, 0, 17, 754 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 758 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 754 },
			["Dkv|garalon"] = { 0, 1, -10, 909 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 246 },
		},
	},
}

