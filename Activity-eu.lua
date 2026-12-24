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
	built = 1798099233,
	builtText = "2026-12-24 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 534 },
			["Ivonsa|garalon"] = { 11, 10, 63, 534 },
			["Kream|shekzeer"] = { 6, 14, -33, 456 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 451 },
			["Gavno|shekzeer"] = { 15, 2, 66, 501 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 501 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 460 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 508 },
			["Savexx|shekzeer"] = { 5, 7, 16, 527 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 347 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 527 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 645 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 554 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 542 },
			["Taillung|shekzeer"] = { 4, 5, -71, 616 },
			["Myk|shekzeer"] = { 1, 6, -34, 550 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 435 },
			["Judithx|shekzeer"] = { 3, 3, -4, 436 },
			["Karnex|shekzeer"] = { 2, 4, -27, 527 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 657 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 702 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 549 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 474 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 479 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 630 },
			["Commitment|shekzeer"] = { 0, 1, -7, 613 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 527 },
			["Warox|shekzeer"] = { 0, 1, 0, 535 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 641 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 534 },
			["Ivonsa|garalon"] = { 11, 10, 63, 534 },
			["Kream|shekzeer"] = { 6, 14, -33, 456 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 451 },
			["Gavno|shekzeer"] = { 15, 2, 66, 501 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 501 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 460 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 508 },
			["Savexx|shekzeer"] = { 5, 8, 11, 527 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 347 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 527 },
			["Taillung|shekzeer"] = { 6, 5, -63, 616 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 645 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 554 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 542 },
			["Myk|shekzeer"] = { 1, 6, -34, 550 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 435 },
			["Judithx|shekzeer"] = { 3, 3, -4, 436 },
			["Karnex|shekzeer"] = { 2, 4, -27, 527 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 657 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 702 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 549 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 474 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 479 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 630 },
			["Commitment|shekzeer"] = { 0, 1, -7, 613 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 527 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 802 },
			["Warox|shekzeer"] = { 0, 1, 0, 535 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 641 },
		},
	},
}

