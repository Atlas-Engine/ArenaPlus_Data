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
	built = 1797138045,
	builtText = "2026-12-13 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Karnex|shekzeer"] = { 1, 1, 7, 168 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["ßonnießlue|shekzeer"] = { 14, 2, 31, 323 },
			["Yhwatch|shekzeer"] = { 14, 2, 38, 321 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 260 },
			["Beastfella|garalon"] = { 5, 8, 10, 293 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 250 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 300 },
			["Dardanët|mirage-raceway"] = { 3, 4, 4, 348 },
			["Karnex|shekzeer"] = { 2, 5, -31, 168 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 326 },
			["Madaurmada|shekzeer"] = { 3, 3, -7, 348 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 348 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 348 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 348 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 364 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 372 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 443 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 371 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 323 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 321 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 348 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 260 },
			["Beastfella|garalon"] = { 5, 8, 10, 293 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 348 },
			["Syncix|everlook"] = { 9, 4, 57, 470 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 382 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 382 },
			["Karnex|shekzeer"] = { 2, 8, -73, 168 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 250 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 300 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 326 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 528 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 363 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 465 },
			["Conservé|shekzeer"] = { 1, 5, -23, 479 },
			["Flárin|shekzeer"] = { 4, 2, -10, 464 },
			["Kostez|shekzeer"] = { 5, 1, 27, 554 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 556 },
			["Zabir|everlook"] = { 1, 5, -28, 479 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 644 },
			["Lemurians|garalon"] = { 2, 3, 9, 633 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 634 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 633 },
			["Alesant|shekzeer"] = { 3, 1, 46, 446 },
			["Betix|shekzeer"] = { 0, 4, -12, 630 },
			["Commitment|shekzeer"] = { 0, 4, -40, 411 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 444 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 367 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 348 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 462 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 456 },
			["Orestis|norushen"] = { 0, 3, -13, 577 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 538 },
			["Tenex|norushen"] = { 0, 3, -17, 552 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 685 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 348 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 528 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 555 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 528 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 457 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 348 },
			["Satåna|garalon"] = { 2, 0, 17, 454 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 459 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 454 },
			["Dkv|garalon"] = { 0, 1, -10, 610 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Glove|garalon"] = { 4, 24, 88, 1086 },
			["Nutellawarr|gehennas"] = { 4, 24, 88, 1085 },
			["Ivonsa|garalon"] = { 13, 13, -1, 364 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 372 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 443 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 371 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 323 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 321 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 348 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 260 },
			["Beastfella|garalon"] = { 5, 8, 10, 293 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 348 },
			["Syncix|everlook"] = { 9, 4, 57, 470 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 382 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 382 },
			["Karnex|shekzeer"] = { 2, 8, -73, 168 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 250 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 300 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 326 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 528 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 363 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 465 },
			["Conservé|shekzeer"] = { 1, 5, -23, 479 },
			["Flárin|shekzeer"] = { 4, 2, -10, 464 },
			["Kostez|shekzeer"] = { 5, 1, 27, 554 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 556 },
			["Zabir|everlook"] = { 1, 5, -28, 479 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 644 },
			["Lemurians|garalon"] = { 2, 3, 9, 633 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 634 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 633 },
			["Alesant|shekzeer"] = { 3, 1, 46, 446 },
			["Betix|shekzeer"] = { 0, 4, -12, 630 },
			["Commitment|shekzeer"] = { 0, 4, -40, 411 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 444 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 367 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 348 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 462 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 456 },
			["Orestis|norushen"] = { 0, 3, -13, 577 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 538 },
			["Tenex|norushen"] = { 0, 3, -17, 552 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 685 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 348 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 528 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 555 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 528 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 457 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 348 },
			["Satåna|garalon"] = { 2, 0, 17, 454 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 459 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 454 },
			["Dkv|garalon"] = { 0, 1, -10, 610 },
		},
	},
}

