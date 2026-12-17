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
	built = 1797483624,
	builtText = "2026-12-17 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Taillung|shekzeer"] = { 7, 7, -34, 251 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 236 },
			["ßonnießlue|shekzeer"] = { 5, 5, -18, 251 },
			["Aereus|shekzeer"] = { 7, 1, 28, 236 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 274 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 273 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 306 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 305 },
			["Ilir|everlook"] = { 1, 2, -11, 346 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 457 },
			["Ilir|everlook"] = { 7, 8, -8, 346 },
			["Synci|shekzeer"] = { 7, 8, -9, 502 },
			["Aereus|shekzeer"] = { 11, 3, 20, 236 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 251 },
			["Taillung|shekzeer"] = { 7, 7, -34, 251 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 665 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 484 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 526 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 516 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 623 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 236 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 682 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 682 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 510 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 274 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 273 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 502 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 505 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 306 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 305 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 706 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 624 },
			["Cavitas|everlook"] = { 1, 0, 7, 495 },
			["Chunglee|everlook"] = { 0, 1, -2, 491 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 446 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 381 },
			["Lohja|hoptallus"] = { 0, 1, 0, 381 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 376 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 517 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 706 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 435 },
			["Satåna|shekzeer"] = { 1, 0, 6, 459 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 491 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 528 },
			["Sossos|hoptallus"] = { 0, 1, -4, 375 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 459 },
			["Xuen|everlook"] = { 1, 0, 7, 495 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Skyráw|shekzeer"] = { 9, 7, 12, 457 },
			["Ilir|everlook"] = { 7, 8, -8, 346 },
			["Synci|shekzeer"] = { 7, 8, -9, 502 },
			["Aereus|shekzeer"] = { 11, 3, 20, 236 },
			["ßonnießlue|shekzeer"] = { 7, 7, -21, 251 },
			["Taillung|shekzeer"] = { 7, 7, -34, 251 },
			["Crazyskill|shekzeer"] = { 9, 4, 29, 665 },
			["Frannkytv|shekzeer"] = { 5, 8, 29, 484 },
			["Missisclone|shekzeer"] = { 8, 5, 5, 526 },
			["Mythrugu|shekzeer"] = { 5, 8, 18, 516 },
			["Сэнжер|flamegor"] = { 0, 12, -59, 623 },
			["Twarlx|shekzeer"] = { 7, 4, 13, 236 },
			["Imbakbka|shekzeer"] = { 5, 3, 115, 682 },
			["Lilrooster|shekzeer"] = { 5, 3, -9, 682 },
			["Biggestegoeu|shekzeer"] = { 7, 0, 29, 510 },
			["Angrycubanx|shekzeer"] = { 1, 4, -36, 274 },
			["Bláckwarrior|shekzeer"] = { 1, 4, -34, 273 },
			["Brazqr|shekzeer"] = { 3, 2, 26, 502 },
			["Rofmagex|mirage-raceway"] = { 3, 2, 16, 505 },
			["Outerspacé|shekzeer"] = { 2, 2, 40, 306 },
			["Smashbangz|shekzeer"] = { 2, 2, 43, 305 },
			["Набрудершафт|flamegor"] = { 3, 1, 62, 706 },
			["Tipsons|shekzeer"] = { 1, 1, 20, 624 },
			["Cavitas|everlook"] = { 1, 0, 7, 495 },
			["Chunglee|everlook"] = { 0, 1, -2, 491 },
			["Gitrdone|shekzeer"] = { 0, 1, -2, 446 },
			["Hasunimi|hoptallus"] = { 0, 1, -4, 381 },
			["Lohja|hoptallus"] = { 0, 1, 0, 381 },
			["Lunkkaa|hoptallus"] = { 0, 1, -2, 376 },
			["Monkaye|mirage-raceway"] = { 0, 1, -5, 517 },
			["Pløgzy|shekzeer"] = { 0, 1, -3, 706 },
			["Rainbowrïder|shekzeer"] = { 0, 1, -1, 435 },
			["Rp|shekzeer"] = { 0, 1, -9, 737 },
			["Satåna|shekzeer"] = { 1, 0, 6, 459 },
			["Semloh|mirage-raceway"] = { 0, 1, -2, 491 },
			["Sokorean|mirage-raceway"] = { 0, 1, -7, 528 },
			["Sossos|hoptallus"] = { 0, 1, -4, 375 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 6, 459 },
			["Xuen|everlook"] = { 1, 0, 7, 495 },
		},
	},
}

