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
	built = 1798095625,
	builtText = "2026-12-24 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 474 },
			["Ivonsa|garalon"] = { 11, 10, 63, 474 },
			["Kream|shekzeer"] = { 6, 14, -33, 396 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 391 },
			["Gavno|shekzeer"] = { 15, 2, 66, 441 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 441 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 400 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 448 },
			["Savexx|shekzeer"] = { 5, 8, 11, 466 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 286 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 466 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 585 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 493 },
			["Taillung|shekzeer"] = { 5, 5, -68, 556 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 481 },
			["Myk|shekzeer"] = { 1, 6, -34, 490 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 375 },
			["Judithx|shekzeer"] = { 3, 3, -4, 376 },
			["Karnex|shekzeer"] = { 2, 4, -27, 466 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 597 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 642 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 489 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 414 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 419 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 570 },
			["Commitment|shekzeer"] = { 0, 1, -7, 553 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 466 },
			["Warox|shekzeer"] = { 0, 1, 0, 475 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 581 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 474 },
			["Ivonsa|garalon"] = { 11, 10, 63, 474 },
			["Kream|shekzeer"] = { 6, 14, -33, 396 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 391 },
			["Gavno|shekzeer"] = { 15, 2, 66, 441 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 441 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 400 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 448 },
			["Savexx|shekzeer"] = { 5, 8, 11, 466 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 286 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 466 },
			["Taillung|shekzeer"] = { 6, 5, -63, 556 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 585 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 493 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 481 },
			["Myk|shekzeer"] = { 1, 6, -34, 490 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 375 },
			["Judithx|shekzeer"] = { 3, 3, -4, 376 },
			["Karnex|shekzeer"] = { 2, 4, -27, 466 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 597 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 642 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 489 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 414 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 419 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 570 },
			["Commitment|shekzeer"] = { 0, 1, -7, 553 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 466 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 742 },
			["Warox|shekzeer"] = { 0, 1, 0, 475 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 581 },
		},
	},
}

