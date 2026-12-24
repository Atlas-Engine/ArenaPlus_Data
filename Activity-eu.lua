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
	built = 1798102825,
	builtText = "2026-12-24 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 0, 1, 0, 63 },
			["Tail|razorfen"] = { 0, 1, 0, 63 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 0, 1, 0, 63 },
			["Tail|razorfen"] = { 0, 1, 0, 63 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 594 },
			["Ivonsa|garalon"] = { 11, 10, 63, 594 },
			["Kream|shekzeer"] = { 6, 14, -33, 516 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 511 },
			["Gavno|shekzeer"] = { 15, 2, 66, 561 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 561 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 520 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 568 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 406 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 601 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 586 },
			["Savexx|shekzeer"] = { 3, 6, -2, 586 },
			["Taillung|shekzeer"] = { 4, 5, -71, 676 },
			["Myk|shekzeer"] = { 1, 6, -34, 610 },
			["Brazqrx|shekzeer"] = { 4, 2, 31, 705 },
			["Deepfull|shekzeer"] = { 4, 2, 34, 613 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 495 },
			["Judithx|shekzeer"] = { 3, 3, -4, 496 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 609 },
			["Derxibro|shekzeer"] = { 1, 3, -31, 717 },
			["Karnex|shekzeer"] = { 1, 3, -28, 586 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 534 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 539 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 690 },
			["Azn|shekzeer"] = { 0, 1, 0, 63 },
			["Commitment|shekzeer"] = { 0, 1, -7, 673 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 586 },
			["Tail|razorfen"] = { 0, 1, 0, 63 },
			["Warox|shekzeer"] = { 0, 1, 0, 595 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 701 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 594 },
			["Ivonsa|garalon"] = { 11, 10, 63, 594 },
			["Kream|shekzeer"] = { 6, 14, -33, 516 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 511 },
			["Gavno|shekzeer"] = { 15, 2, 66, 561 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 561 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 520 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 568 },
			["Savexx|shekzeer"] = { 5, 8, 11, 586 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 406 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 586 },
			["Taillung|shekzeer"] = { 6, 5, -63, 676 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 705 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 613 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 601 },
			["Myk|shekzeer"] = { 1, 6, -34, 610 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 495 },
			["Judithx|shekzeer"] = { 3, 3, -4, 496 },
			["Karnex|shekzeer"] = { 2, 4, -27, 586 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 717 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 762 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 609 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 534 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 539 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 690 },
			["Azn|shekzeer"] = { 0, 1, 0, 63 },
			["Commitment|shekzeer"] = { 0, 1, -7, 673 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 586 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 862 },
			["Tail|razorfen"] = { 0, 1, 0, 63 },
			["Warox|shekzeer"] = { 0, 1, 0, 595 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 701 },
		},
	},
}

