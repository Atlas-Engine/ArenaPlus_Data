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
	built = 1798106423,
	builtText = "2026-12-24 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 0, 1, 0, 123 },
			["Tail|razorfen"] = { 0, 1, 0, 123 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 0, 1, 0, 123 },
			["Tail|razorfen"] = { 0, 1, 0, 123 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 654 },
			["Ivonsa|garalon"] = { 11, 10, 63, 654 },
			["Kream|shekzeer"] = { 6, 14, -33, 576 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 571 },
			["Gavno|shekzeer"] = { 15, 2, 66, 621 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 621 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 580 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 628 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 466 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 661 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 646 },
			["Savexx|shekzeer"] = { 3, 6, -2, 646 },
			["Myk|shekzeer"] = { 1, 6, -34, 670 },
			["Deepfull|shekzeer"] = { 4, 2, 34, 673 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 555 },
			["Judithx|shekzeer"] = { 3, 3, -4, 556 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 669 },
			["Karnex|shekzeer"] = { 1, 3, -28, 646 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 594 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 599 },
			["Azn|shekzeer"] = { 0, 1, 0, 123 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 646 },
			["Tail|razorfen"] = { 0, 1, 0, 123 },
			["Warox|shekzeer"] = { 0, 1, 0, 655 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 654 },
			["Ivonsa|garalon"] = { 11, 10, 63, 654 },
			["Kream|shekzeer"] = { 6, 14, -33, 576 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 571 },
			["Gavno|shekzeer"] = { 15, 2, 66, 621 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 621 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 580 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 628 },
			["Savexx|shekzeer"] = { 5, 8, 11, 646 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 466 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 646 },
			["Taillung|shekzeer"] = { 6, 5, -63, 736 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 765 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 673 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 661 },
			["Myk|shekzeer"] = { 1, 6, -34, 670 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 555 },
			["Judithx|shekzeer"] = { 3, 3, -4, 556 },
			["Karnex|shekzeer"] = { 2, 4, -27, 646 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 777 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 822 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 669 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 594 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 599 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 750 },
			["Azn|shekzeer"] = { 0, 1, 0, 123 },
			["Commitment|shekzeer"] = { 0, 1, -7, 733 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 646 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 922 },
			["Tail|razorfen"] = { 0, 1, 0, 123 },
			["Warox|shekzeer"] = { 0, 1, 0, 655 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 761 },
		},
	},
}

