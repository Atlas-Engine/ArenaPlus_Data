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
	built = 1798110023,
	builtText = "2026-12-24 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 5, 4, 107, 3 },
			["Dmforboost|garalon"] = { 4, 5, 86, 3 },
			["Shoe|shekzeer"] = { 4, 5, 86, 3 },
			["Tail|razorfen"] = { 5, 4, 107, 1 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 5, 4, 107, 3 },
			["Dmforboost|garalon"] = { 4, 5, 86, 3 },
			["Shoe|shekzeer"] = { 4, 5, 86, 3 },
			["Tail|razorfen"] = { 5, 4, 107, 1 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 5, 5, 107, 3 },
			["Tail|razorfen"] = { 5, 5, 107, 1 },
			["Dmforboost|garalon"] = { 4, 5, 86, 3 },
			["Shoe|shekzeer"] = { 4, 5, 86, 3 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 714 },
			["Kream|shekzeer"] = { 6, 14, -33, 636 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 631 },
			["Gavno|shekzeer"] = { 15, 2, 66, 681 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 681 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 640 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 688 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 526 },
			["Azn|shekzeer"] = { 5, 5, 107, 3 },
			["Tail|razorfen"] = { 5, 5, 107, 1 },
			["Dmforboost|garalon"] = { 4, 5, 86, 3 },
			["Ivonsa|garalon"] = { 6, 3, 36, 714 },
			["Madapasaax|shekzeer"] = { 4, 5, -75, 706 },
			["Savexx|shekzeer"] = { 3, 6, -2, 706 },
			["Shoe|shekzeer"] = { 4, 5, 86, 3 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 615 },
			["Judithx|shekzeer"] = { 3, 3, -4, 616 },
			["Karnex|shekzeer"] = { 1, 3, -28, 706 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 654 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 659 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 706 },
			["Warox|shekzeer"] = { 0, 1, 0, 715 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 714 },
			["Ivonsa|garalon"] = { 11, 10, 63, 714 },
			["Kream|shekzeer"] = { 6, 14, -33, 636 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 631 },
			["Gavno|shekzeer"] = { 15, 2, 66, 681 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 681 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 640 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 688 },
			["Savexx|shekzeer"] = { 5, 8, 11, 706 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 526 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 706 },
			["Taillung|shekzeer"] = { 6, 5, -63, 796 },
			["Azn|shekzeer"] = { 5, 5, 107, 3 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 825 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 733 },
			["Tail|razorfen"] = { 5, 5, 107, 1 },
			["Dmforboost|garalon"] = { 4, 5, 86, 3 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 721 },
			["Shoe|shekzeer"] = { 4, 5, 86, 3 },
			["Myk|shekzeer"] = { 1, 6, -34, 730 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 615 },
			["Judithx|shekzeer"] = { 3, 3, -4, 616 },
			["Karnex|shekzeer"] = { 2, 4, -27, 706 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 837 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 882 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 729 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 654 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 659 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 810 },
			["Commitment|shekzeer"] = { 0, 1, -7, 793 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 706 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 982 },
			["Warox|shekzeer"] = { 0, 1, 0, 715 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 821 },
		},
	},
}

