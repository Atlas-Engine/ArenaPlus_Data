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
	built = 1797152429,
	builtText = "2026-12-13 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 47 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 47 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 47 },
			["Mud|garalon"] = { 17, 0, 321, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 47 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 47 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 47 },
			["Mud|garalon"] = { 17, 0, 321, 47 },
			["Soup|garalon"] = { 1, 3, 18, 168 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 47 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 47 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 47 },
			["Mud|garalon"] = { 17, 0, 321, 47 },
			["Soup|garalon"] = { 1, 3, 18, 168 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 186 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Glove|garalon"] = { 3, 19, 45, 47 },
			["Nutellawarr|gehennas"] = { 3, 19, 45, 47 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 47 },
			["Frannkytv|shekzeer"] = { 8, 9, 63, 611 },
			["Mud|garalon"] = { 17, 0, 321, 47 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 611 },
			["ßonnießlue|shekzeer"] = { 14, 2, 31, 563 },
			["Yhwatch|shekzeer"] = { 14, 2, 38, 561 },
			["Ivonsa|garalon"] = { 7, 7, 11, 604 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 500 },
			["Beastfella|garalon"] = { 5, 8, 10, 532 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 622 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 622 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 490 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 540 },
			["Bozzclqwnx|shekzeer"] = { 3, 4, -22, 683 },
			["Dardanët|mirage-raceway"] = { 3, 4, 4, 587 },
			["Karnex|shekzeer"] = { 2, 5, -31, 407 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 566 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 603 },
			["Conservé|shekzeer"] = { 1, 5, -23, 718 },
			["Madaurmada|shekzeer"] = { 3, 3, -7, 587 },
			["Zabir|everlook"] = { 1, 5, -28, 719 },
			["Alesant|shekzeer"] = { 3, 1, 46, 686 },
			["Bakomba|shekzeer"] = { 2, 2, -16, 704 },
			["Commitment|shekzeer"] = { 0, 4, -40, 650 },
			["Flárin|shekzeer"] = { 2, 2, -18, 703 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 684 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 607 },
			["Soup|garalon"] = { 1, 3, 18, 168 },
			["Syncix|everlook"] = { 2, 2, 7, 710 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 587 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 702 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 696 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 587 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 697 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 587 },
			["Satåna|garalon"] = { 2, 0, 17, 694 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 698 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 694 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 186 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 7, 43, 133, 47 },
			["Nutellawarr|gehennas"] = { 7, 43, 133, 47 },
			["Ivonsa|garalon"] = { 13, 13, -1, 604 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 47 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 611 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 683 },
			["Mud|garalon"] = { 17, 0, 321, 47 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 611 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 563 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 561 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 587 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 500 },
			["Beastfella|garalon"] = { 5, 8, 10, 532 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 587 },
			["Syncix|everlook"] = { 9, 4, 57, 710 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 622 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 622 },
			["Karnex|shekzeer"] = { 2, 8, -73, 407 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 490 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 540 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 566 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 767 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 603 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 704 },
			["Conservé|shekzeer"] = { 1, 5, -23, 718 },
			["Flárin|shekzeer"] = { 4, 2, -10, 703 },
			["Kostez|shekzeer"] = { 5, 1, 27, 794 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 795 },
			["Zabir|everlook"] = { 1, 5, -28, 719 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 884 },
			["Lemurians|garalon"] = { 2, 3, 9, 873 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 874 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 873 },
			["Alesant|shekzeer"] = { 3, 1, 46, 686 },
			["Betix|shekzeer"] = { 0, 4, -12, 870 },
			["Commitment|shekzeer"] = { 0, 4, -40, 650 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 684 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 607 },
			["Soup|garalon"] = { 1, 3, 18, 168 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 587 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 702 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 696 },
			["Orestis|norushen"] = { 0, 3, -13, 817 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 778 },
			["Tenex|norushen"] = { 0, 3, -17, 792 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 925 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 587 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 767 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 795 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 767 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 697 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 587 },
			["Satåna|garalon"] = { 2, 0, 17, 694 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 698 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 694 },
			["Dkv|garalon"] = { 0, 1, -10, 849 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 186 },
		},
	},
}

