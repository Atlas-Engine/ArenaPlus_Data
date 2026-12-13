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
	built = 1797159625,
	builtText = "2026-12-13 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 167 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 167 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 167 },
			["Mud|garalon"] = { 17, 0, 321, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 167 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 167 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 167 },
			["Mud|garalon"] = { 17, 0, 321, 167 },
			["Soup|garalon"] = { 1, 3, 18, 288 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 306 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 167 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 167 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 167 },
			["Mud|garalon"] = { 17, 0, 321, 167 },
			["ßonnießlue|shekzeer"] = { 14, 2, 31, 683 },
			["Yhwatch|shekzeer"] = { 14, 2, 38, 681 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 620 },
			["Beastfella|garalon"] = { 5, 8, 10, 652 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 610 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 660 },
			["Dardanët|mirage-raceway"] = { 3, 4, 4, 707 },
			["Karnex|shekzeer"] = { 2, 5, -31, 527 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 686 },
			["Madaurmada|shekzeer"] = { 3, 3, -7, 707 },
			["Soup|garalon"] = { 1, 3, 18, 288 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 707 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 707 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 707 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 306 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 724 },
			["Glove|garalon"] = { 3, 19, 45, 167 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 167 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 167 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 731 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 803 },
			["Mud|garalon"] = { 17, 0, 321, 167 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 731 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 683 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 681 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 707 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 620 },
			["Beastfella|garalon"] = { 5, 8, 10, 652 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 707 },
			["Syncix|everlook"] = { 9, 4, 57, 830 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 742 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 742 },
			["Karnex|shekzeer"] = { 2, 8, -73, 527 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 610 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 660 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 686 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 887 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 723 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 824 },
			["Conservé|shekzeer"] = { 1, 5, -23, 838 },
			["Flárin|shekzeer"] = { 4, 2, -10, 823 },
			["Kostez|shekzeer"] = { 5, 1, 27, 914 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 915 },
			["Zabir|everlook"] = { 1, 5, -28, 839 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 1004 },
			["Lemurians|garalon"] = { 2, 3, 9, 992 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 994 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 993 },
			["Alesant|shekzeer"] = { 3, 1, 46, 806 },
			["Betix|shekzeer"] = { 0, 4, -12, 990 },
			["Commitment|shekzeer"] = { 0, 4, -40, 770 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 803 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 727 },
			["Soup|garalon"] = { 1, 3, 18, 288 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 707 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 822 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 816 },
			["Orestis|norushen"] = { 0, 3, -13, 937 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 897 },
			["Tenex|norushen"] = { 0, 3, -17, 912 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 1045 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 707 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 887 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 915 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 887 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 817 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 707 },
			["Satåna|garalon"] = { 2, 0, 17, 814 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 818 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 814 },
			["Dkv|garalon"] = { 0, 1, -10, 969 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 306 },
		},
	},
}

