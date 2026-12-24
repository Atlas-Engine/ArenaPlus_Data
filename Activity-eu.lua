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
	built = 1798128021,
	builtText = "2026-12-24 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 1, 3, 20, 148 },
			["Tail|razorfen"] = { 1, 3, 20, 144 },
			["Dmforboost|garalon"] = { 2, 1, 41, 148 },
			["Shoe|shekzeer"] = { 2, 1, 41, 148 },
			["Hapless|everlook"] = { 1, 0, 4, 139 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 139 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 7, 127, 148 },
			["Tail|razorfen"] = { 6, 7, 127, 144 },
			["Dmforboost|garalon"] = { 6, 6, 127, 148 },
			["Shoe|shekzeer"] = { 6, 6, 127, 148 },
			["Hapless|everlook"] = { 1, 0, 4, 139 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 139 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 8, 127, 148 },
			["Tail|razorfen"] = { 6, 8, 127, 144 },
			["Dmforboost|garalon"] = { 6, 6, 127, 148 },
			["Shoe|shekzeer"] = { 6, 6, 127, 148 },
			["Hapless|everlook"] = { 1, 0, 4, 139 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 139 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 1014 },
			["Ivonsa|garalon"] = { 11, 10, 63, 1014 },
			["Kream|shekzeer"] = { 6, 14, -33, 936 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 931 },
			["Gavno|shekzeer"] = { 15, 2, 66, 981 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 981 },
			["Azn|shekzeer"] = { 6, 8, 127, 148 },
			["Tail|razorfen"] = { 6, 8, 127, 144 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 940 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 988 },
			["Savexx|shekzeer"] = { 5, 8, 11, 1006 },
			["Dmforboost|garalon"] = { 6, 6, 127, 148 },
			["Shoe|shekzeer"] = { 6, 6, 127, 148 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 826 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 1006 },
			["Taillung|shekzeer"] = { 6, 5, -63, 1096 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 1125 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 1021 },
			["Myk|shekzeer"] = { 1, 6, -34, 1030 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 915 },
			["Judithx|shekzeer"] = { 3, 3, -4, 916 },
			["Karnex|shekzeer"] = { 2, 4, -27, 1006 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 1137 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 1182 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 1029 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 954 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 959 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 1110 },
			["Commitment|shekzeer"] = { 0, 1, -7, 1093 },
			["Hapless|everlook"] = { 1, 0, 4, 139 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 1006 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 1282 },
			["Warox|shekzeer"] = { 0, 1, 0, 1015 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 1121 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 139 },
		},
	},
}

