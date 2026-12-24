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
	built = 1798092025,
	builtText = "2026-12-24 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 1, 6, -24, 336 },
			["Цианидвектор|flamegor"] = { 1, 6, -29, 331 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 315 },
			["Judithx|shekzeer"] = { 3, 3, -4, 316 },
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 226 },
			["Talbyfirst|shekzeer"] = { 3, 2, 11, 340 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 354 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 359 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 414 },
			["Ivonsa|garalon"] = { 11, 10, 63, 414 },
			["Kream|shekzeer"] = { 6, 14, -33, 336 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 331 },
			["Gavno|shekzeer"] = { 15, 2, 66, 381 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 381 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 340 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 388 },
			["Savexx|shekzeer"] = { 5, 8, 11, 406 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 226 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 406 },
			["Taillung|shekzeer"] = { 6, 5, -63, 496 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 525 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 433 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 421 },
			["Myk|shekzeer"] = { 1, 6, -34, 430 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 315 },
			["Judithx|shekzeer"] = { 3, 3, -4, 316 },
			["Karnex|shekzeer"] = { 2, 4, -27, 406 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 537 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 582 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 429 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 354 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 359 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 510 },
			["Commitment|shekzeer"] = { 0, 1, -7, 493 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 406 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 682 },
			["Warox|shekzeer"] = { 0, 1, 0, 415 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 521 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 414 },
			["Ivonsa|garalon"] = { 11, 10, 63, 414 },
			["Kream|shekzeer"] = { 6, 14, -33, 336 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 331 },
			["Gavno|shekzeer"] = { 15, 2, 66, 381 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 381 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 340 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 388 },
			["Savexx|shekzeer"] = { 5, 8, 11, 406 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 226 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 406 },
			["Taillung|shekzeer"] = { 6, 5, -63, 496 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 525 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 433 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 421 },
			["Myk|shekzeer"] = { 1, 6, -34, 430 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 315 },
			["Judithx|shekzeer"] = { 3, 3, -4, 316 },
			["Karnex|shekzeer"] = { 2, 4, -27, 406 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 537 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 582 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 429 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 354 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 359 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 510 },
			["Commitment|shekzeer"] = { 0, 1, -7, 493 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 406 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 682 },
			["Warox|shekzeer"] = { 0, 1, 0, 415 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 521 },
		},
	},
}

