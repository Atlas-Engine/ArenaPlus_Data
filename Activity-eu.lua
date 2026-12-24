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
	built = 1798088425,
	builtText = "2026-12-24 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 354 },
			["Kream|shekzeer"] = { 6, 14, -33, 276 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 271 },
			["Gavno|shekzeer"] = { 15, 2, 66, 321 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 321 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 280 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 328 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 166 },
			["Ivonsa|garalon"] = { 6, 3, 36, 354 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 346 },
			["Savexx|shekzeer"] = { 3, 6, -2, 346 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 255 },
			["Judithx|shekzeer"] = { 3, 3, -4, 256 },
			["Karnex|shekzeer"] = { 1, 3, -28, 346 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 294 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 299 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 346 },
			["Warox|shekzeer"] = { 0, 1, 0, 355 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 354 },
			["Ivonsa|garalon"] = { 11, 10, 63, 354 },
			["Kream|shekzeer"] = { 6, 14, -33, 276 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 271 },
			["Gavno|shekzeer"] = { 15, 2, 66, 321 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 321 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 280 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 328 },
			["Savexx|shekzeer"] = { 5, 8, 11, 346 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 166 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 346 },
			["Taillung|shekzeer"] = { 6, 5, -63, 436 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 465 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 373 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 361 },
			["Myk|shekzeer"] = { 1, 6, -34, 370 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 255 },
			["Judithx|shekzeer"] = { 3, 3, -4, 256 },
			["Karnex|shekzeer"] = { 2, 4, -27, 346 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 477 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 522 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 369 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 294 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 299 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 450 },
			["Commitment|shekzeer"] = { 0, 1, -7, 433 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 346 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 622 },
			["Warox|shekzeer"] = { 0, 1, 0, 355 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 461 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 354 },
			["Ivonsa|garalon"] = { 11, 10, 63, 354 },
			["Kream|shekzeer"] = { 6, 14, -33, 276 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 271 },
			["Gavno|shekzeer"] = { 15, 2, 66, 321 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 321 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 280 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 328 },
			["Savexx|shekzeer"] = { 5, 8, 11, 346 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 166 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 346 },
			["Taillung|shekzeer"] = { 6, 5, -63, 436 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 465 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 373 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 361 },
			["Myk|shekzeer"] = { 1, 6, -34, 370 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 255 },
			["Judithx|shekzeer"] = { 3, 3, -4, 256 },
			["Karnex|shekzeer"] = { 2, 4, -27, 346 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 477 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 522 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 369 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 294 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 299 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 450 },
			["Commitment|shekzeer"] = { 0, 1, -7, 433 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 346 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 622 },
			["Warox|shekzeer"] = { 0, 1, 0, 355 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 461 },
		},
	},
}

