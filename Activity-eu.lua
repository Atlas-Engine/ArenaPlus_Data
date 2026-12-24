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
	built = 1798120829,
	builtText = "2026-12-24 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 1, 3, 20, 28 },
			["Tail|razorfen"] = { 1, 3, 20, 24 },
			["Dmforboost|garalon"] = { 2, 1, 41, 28 },
			["Shoe|shekzeer"] = { 2, 1, 41, 28 },
			["Hapless|everlook"] = { 1, 0, 4, 19 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 19 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 1, 3, 20, 28 },
			["Tail|razorfen"] = { 1, 3, 20, 24 },
			["Dmforboost|garalon"] = { 2, 1, 41, 28 },
			["Shoe|shekzeer"] = { 2, 1, 41, 28 },
			["Hapless|everlook"] = { 1, 0, 4, 19 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 19 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 7, 127, 28 },
			["Tail|razorfen"] = { 6, 7, 127, 24 },
			["Dmforboost|garalon"] = { 6, 6, 127, 28 },
			["Shoe|shekzeer"] = { 6, 6, 127, 28 },
			["Hapless|everlook"] = { 1, 0, 4, 19 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 19 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 8, 127, 28 },
			["Tail|razorfen"] = { 6, 8, 127, 24 },
			["Dmforboost|garalon"] = { 6, 6, 127, 28 },
			["Shoe|shekzeer"] = { 6, 6, 127, 28 },
			["Abdiwallahi|shekzeer"] = { 3, 2, 8, 706 },
			["Hapless|everlook"] = { 1, 0, 4, 19 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 19 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 894 },
			["Ivonsa|garalon"] = { 11, 10, 63, 894 },
			["Kream|shekzeer"] = { 6, 14, -33, 816 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 811 },
			["Gavno|shekzeer"] = { 15, 2, 66, 861 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 861 },
			["Azn|shekzeer"] = { 6, 8, 127, 28 },
			["Tail|razorfen"] = { 6, 8, 127, 24 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 820 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 868 },
			["Savexx|shekzeer"] = { 5, 8, 11, 886 },
			["Dmforboost|garalon"] = { 6, 6, 127, 28 },
			["Shoe|shekzeer"] = { 6, 6, 127, 28 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 706 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 886 },
			["Taillung|shekzeer"] = { 6, 5, -63, 976 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 1005 },
			["Deepfull|shekzeer"] = { 5, 5, 12, 913 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 902 },
			["Myk|shekzeer"] = { 1, 6, -34, 910 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 795 },
			["Judithx|shekzeer"] = { 3, 3, -4, 796 },
			["Karnex|shekzeer"] = { 2, 4, -27, 886 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 1017 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 1062 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 909 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 834 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 839 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 990 },
			["Commitment|shekzeer"] = { 0, 1, -7, 973 },
			["Hapless|everlook"] = { 1, 0, 4, 19 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 886 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 1162 },
			["Warox|shekzeer"] = { 0, 1, 0, 895 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 1001 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 19 },
		},
	},
}

