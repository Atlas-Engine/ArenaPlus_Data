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
	built = 1797141629,
	builtText = "2026-12-13 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 6 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Hangaku|shekzeer"] = { 1, 0, 2, 6 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Beastfella|garalon"] = { 4, 6, 6, 352 },
			["Pløgzyx|shekzeer"] = { 10, 0, 82, 320 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 310 },
			["Hexencheriff|garalon"] = { 4, 4, 37, 360 },
			["Karnex|shekzeer"] = { 1, 1, 7, 227 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 6 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 424 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 503 },
			["Frannkytv|shekzeer"] = { 8, 9, 63, 431 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 431 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 383 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 381 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 407 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 320 },
			["Beastfella|garalon"] = { 5, 8, 10, 352 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 407 },
			["Syncix|everlook"] = { 9, 4, 57, 530 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 442 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 442 },
			["Karnex|shekzeer"] = { 2, 8, -73, 227 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 310 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 360 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 386 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 587 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 423 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 524 },
			["Conservé|shekzeer"] = { 1, 5, -23, 538 },
			["Flárin|shekzeer"] = { 4, 2, -10, 523 },
			["Kostez|shekzeer"] = { 5, 1, 27, 614 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 615 },
			["Zabir|everlook"] = { 1, 5, -28, 539 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 704 },
			["Lemurians|garalon"] = { 2, 3, 9, 693 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 694 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 693 },
			["Alesant|shekzeer"] = { 3, 1, 46, 506 },
			["Betix|shekzeer"] = { 0, 4, -12, 690 },
			["Commitment|shekzeer"] = { 0, 4, -40, 470 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 504 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 427 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 407 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 522 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 516 },
			["Orestis|norushen"] = { 0, 3, -13, 637 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 598 },
			["Tenex|norushen"] = { 0, 3, -17, 612 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 407 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 587 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 615 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 587 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 517 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 407 },
			["Satåna|garalon"] = { 2, 0, 17, 514 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 518 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 514 },
			["Dkv|garalon"] = { 0, 1, -10, 669 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 6 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 1146 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 1145 },
			["Ivonsa|garalon"] = { 13, 13, -1, 424 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 431 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 503 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 431 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 383 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 381 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 407 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 320 },
			["Beastfella|garalon"] = { 5, 8, 10, 352 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 407 },
			["Syncix|everlook"] = { 9, 4, 57, 530 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 442 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 442 },
			["Karnex|shekzeer"] = { 2, 8, -73, 227 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 310 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 360 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 386 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 587 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 423 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 524 },
			["Conservé|shekzeer"] = { 1, 5, -23, 538 },
			["Flárin|shekzeer"] = { 4, 2, -10, 523 },
			["Kostez|shekzeer"] = { 5, 1, 27, 614 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 615 },
			["Zabir|everlook"] = { 1, 5, -28, 539 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 704 },
			["Lemurians|garalon"] = { 2, 3, 9, 693 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 694 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 693 },
			["Alesant|shekzeer"] = { 3, 1, 46, 506 },
			["Betix|shekzeer"] = { 0, 4, -12, 690 },
			["Commitment|shekzeer"] = { 0, 4, -40, 470 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 504 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 427 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 407 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 522 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 516 },
			["Orestis|norushen"] = { 0, 3, -13, 637 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 598 },
			["Tenex|norushen"] = { 0, 3, -17, 612 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 745 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 407 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 587 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 615 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 587 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 517 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 407 },
			["Satåna|garalon"] = { 2, 0, 17, 514 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 518 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 514 },
			["Dkv|garalon"] = { 0, 1, -10, 669 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 6 },
		},
	},
}

