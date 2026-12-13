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
	built = 1797148829,
	builtText = "2026-12-13 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Soup|garalon"] = { 1, 3, 18, 108 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 126 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Soup|garalon"] = { 1, 3, 18, 108 },
			["Karnex|shekzeer"] = { 1, 1, 7, 347 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 126 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 8, 9, 63, 551 },
			["Ivonsa|garalon"] = { 9, 8, 21, 544 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 551 },
			["ßonnießlue|shekzeer"] = { 14, 2, 31, 503 },
			["Yhwatch|shekzeer"] = { 14, 2, 38, 501 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 527 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 440 },
			["Beastfella|garalon"] = { 5, 8, 10, 472 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 527 },
			["Syncix|everlook"] = { 9, 4, 57, 650 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 562 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 562 },
			["Bozzclqwnx|shekzeer"] = { 5, 5, -15, 623 },
			["Karnex|shekzeer"] = { 2, 8, -73, 347 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 430 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 480 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 506 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 707 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 543 },
			["Conservé|shekzeer"] = { 1, 5, -23, 658 },
			["Zabir|everlook"] = { 1, 5, -28, 659 },
			["Alesant|shekzeer"] = { 3, 1, 46, 626 },
			["Bakomba|shekzeer"] = { 2, 2, -16, 644 },
			["Commitment|shekzeer"] = { 0, 4, -40, 590 },
			["Flárin|shekzeer"] = { 2, 2, -18, 643 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 624 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 547 },
			["Soup|garalon"] = { 1, 3, 18, 108 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 527 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 642 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 636 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 718 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 527 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 707 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 707 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 637 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 527 },
			["Satåna|garalon"] = { 2, 0, 17, 634 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 638 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 634 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 126 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 1266 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 1265 },
			["Ivonsa|garalon"] = { 13, 13, -1, 544 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 551 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 623 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 551 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 503 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 501 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 527 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 440 },
			["Beastfella|garalon"] = { 5, 8, 10, 472 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 527 },
			["Syncix|everlook"] = { 9, 4, 57, 650 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 562 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 562 },
			["Karnex|shekzeer"] = { 2, 8, -73, 347 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 430 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 480 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 506 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 707 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 543 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 644 },
			["Conservé|shekzeer"] = { 1, 5, -23, 658 },
			["Flárin|shekzeer"] = { 4, 2, -10, 643 },
			["Kostez|shekzeer"] = { 5, 1, 27, 734 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 735 },
			["Zabir|everlook"] = { 1, 5, -28, 659 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 824 },
			["Lemurians|garalon"] = { 2, 3, 9, 813 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 814 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 813 },
			["Alesant|shekzeer"] = { 3, 1, 46, 626 },
			["Betix|shekzeer"] = { 0, 4, -12, 810 },
			["Commitment|shekzeer"] = { 0, 4, -40, 590 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 624 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 547 },
			["Soup|garalon"] = { 1, 3, 18, 108 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 527 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 642 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 636 },
			["Orestis|norushen"] = { 0, 3, -13, 757 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 718 },
			["Tenex|norushen"] = { 0, 3, -17, 732 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 865 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 527 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 707 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 735 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 707 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 637 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 527 },
			["Satåna|garalon"] = { 2, 0, 17, 634 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 638 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 634 },
			["Dkv|garalon"] = { 0, 1, -10, 789 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 126 },
		},
	},
}

