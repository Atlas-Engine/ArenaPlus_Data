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
	built = 1798113624,
	builtText = "2026-12-24 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 5, 4, 107, 63 },
			["Dmforboost|garalon"] = { 4, 5, 86, 63 },
			["Shoe|shekzeer"] = { 4, 5, 86, 63 },
			["Tail|razorfen"] = { 5, 4, 107, 61 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 5, 5, 107, 63 },
			["Tail|razorfen"] = { 5, 5, 107, 61 },
			["Dmforboost|garalon"] = { 4, 5, 86, 63 },
			["Shoe|shekzeer"] = { 4, 5, 86, 63 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 5, 5, 107, 63 },
			["Tail|razorfen"] = { 5, 5, 107, 61 },
			["Dmforboost|garalon"] = { 4, 5, 86, 63 },
			["Shoe|shekzeer"] = { 4, 5, 86, 63 },
			["Kream|shekzeer"] = { 1, 6, -24, 696 },
			["Цианидвектор|flamegor"] = { 1, 6, -29, 691 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 675 },
			["Judithx|shekzeer"] = { 3, 3, -4, 676 },
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 586 },
			["Talbyfirst|shekzeer"] = { 3, 2, 11, 700 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 714 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 719 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 774 },
			["Ivonsa|garalon"] = { 11, 10, 63, 774 },
			["Kream|shekzeer"] = { 6, 14, -33, 696 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 691 },
			["Gavno|shekzeer"] = { 15, 2, 66, 741 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 741 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 700 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 748 },
			["Savexx|shekzeer"] = { 5, 8, 11, 766 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 586 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 766 },
			["Taillung|shekzeer"] = { 6, 5, -63, 856 },
			["Azn|shekzeer"] = { 5, 5, 107, 63 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 885 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 793 },
			["Tail|razorfen"] = { 5, 5, 107, 61 },
			["Dmforboost|garalon"] = { 4, 5, 86, 63 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 781 },
			["Shoe|shekzeer"] = { 4, 5, 86, 63 },
			["Myk|shekzeer"] = { 1, 6, -34, 790 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 675 },
			["Judithx|shekzeer"] = { 3, 3, -4, 676 },
			["Karnex|shekzeer"] = { 2, 4, -27, 766 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 897 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 942 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 789 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 714 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 719 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 870 },
			["Commitment|shekzeer"] = { 0, 1, -7, 853 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 766 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 1042 },
			["Warox|shekzeer"] = { 0, 1, 0, 775 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 881 },
		},
	},
}

