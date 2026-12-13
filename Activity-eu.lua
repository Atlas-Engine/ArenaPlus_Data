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
	built = 1797145236,
	builtText = "2026-12-13 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Soup|garalon"] = { 1, 3, 18, 49 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Soup|garalon"] = { 1, 3, 18, 49 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 66 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Soup|garalon"] = { 1, 3, 18, 49 },
			["Karnex|shekzeer"] = { 1, 1, 7, 288 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 66 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 10, 10, 11, 484 },
			["Frannkytv|shekzeer"] = { 8, 9, 63, 491 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 491 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 443 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 441 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 468 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 380 },
			["Beastfella|garalon"] = { 5, 8, 10, 412 },
			["Bozzclqwnx|shekzeer"] = { 6, 7, -27, 563 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 468 },
			["Syncix|everlook"] = { 9, 4, 57, 590 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 502 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 502 },
			["Karnex|shekzeer"] = { 2, 8, -73, 288 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 370 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 420 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 446 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 648 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 483 },
			["Conservé|shekzeer"] = { 1, 5, -23, 599 },
			["Kostez|shekzeer"] = { 5, 1, 27, 674 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 675 },
			["Zabir|everlook"] = { 1, 5, -28, 599 },
			["Alesant|shekzeer"] = { 3, 1, 46, 566 },
			["Bakomba|shekzeer"] = { 2, 2, -16, 585 },
			["Commitment|shekzeer"] = { 0, 4, -40, 530 },
			["Flárin|shekzeer"] = { 2, 2, -18, 583 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 564 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 487 },
			["Soup|garalon"] = { 1, 3, 18, 49 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 468 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 582 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 576 },
			["Orestis|norushen"] = { 0, 3, -13, 697 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 658 },
			["Tenex|norushen"] = { 0, 3, -17, 672 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 468 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 648 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 675 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 648 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 577 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 468 },
			["Satåna|garalon"] = { 2, 0, 17, 574 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 579 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 574 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 66 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 1206 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 1205 },
			["Ivonsa|garalon"] = { 13, 13, -1, 484 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 491 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 563 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 491 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 443 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 441 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 468 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 380 },
			["Beastfella|garalon"] = { 5, 8, 10, 412 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 468 },
			["Syncix|everlook"] = { 9, 4, 57, 590 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 502 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 502 },
			["Karnex|shekzeer"] = { 2, 8, -73, 288 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 370 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 420 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 446 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 648 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 483 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 585 },
			["Conservé|shekzeer"] = { 1, 5, -23, 599 },
			["Flárin|shekzeer"] = { 4, 2, -10, 583 },
			["Kostez|shekzeer"] = { 5, 1, 27, 674 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 675 },
			["Zabir|everlook"] = { 1, 5, -28, 599 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 764 },
			["Lemurians|garalon"] = { 2, 3, 9, 753 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 754 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 753 },
			["Alesant|shekzeer"] = { 3, 1, 46, 566 },
			["Betix|shekzeer"] = { 0, 4, -12, 750 },
			["Commitment|shekzeer"] = { 0, 4, -40, 530 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 564 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 487 },
			["Soup|garalon"] = { 1, 3, 18, 49 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 468 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 582 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 576 },
			["Orestis|norushen"] = { 0, 3, -13, 697 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 658 },
			["Tenex|norushen"] = { 0, 3, -17, 672 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 805 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 468 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 648 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 675 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 648 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 577 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 468 },
			["Satåna|garalon"] = { 2, 0, 17, 574 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 579 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 574 },
			["Dkv|garalon"] = { 0, 1, -10, 729 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 66 },
		},
	},
}

