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
	built = 1798124425,
	builtText = "2026-12-24 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 1, 3, 20, 88 },
			["Tail|razorfen"] = { 1, 3, 20, 84 },
			["Dmforboost|garalon"] = { 2, 1, 41, 88 },
			["Shoe|shekzeer"] = { 2, 1, 41, 88 },
			["Hapless|everlook"] = { 1, 0, 4, 79 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 79 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 7, 127, 88 },
			["Tail|razorfen"] = { 6, 7, 127, 84 },
			["Dmforboost|garalon"] = { 6, 6, 127, 88 },
			["Shoe|shekzeer"] = { 6, 6, 127, 88 },
			["Hapless|everlook"] = { 1, 0, 4, 79 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 79 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 6, 8, 127, 88 },
			["Tail|razorfen"] = { 6, 8, 127, 84 },
			["Dmforboost|garalon"] = { 6, 6, 127, 88 },
			["Shoe|shekzeer"] = { 6, 6, 127, 88 },
			["Hapless|everlook"] = { 1, 0, 4, 79 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 79 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Bozzclqwnx|shekzeer"] = { 11, 10, 52, 954 },
			["Ivonsa|garalon"] = { 11, 10, 63, 954 },
			["Kream|shekzeer"] = { 6, 14, -33, 876 },
			["Цианидвектор|flamegor"] = { 6, 14, -58, 871 },
			["Gavno|shekzeer"] = { 15, 2, 66, 921 },
			["ßonnießlue|shekzeer"] = { 15, 2, 66, 921 },
			["Azn|shekzeer"] = { 6, 8, 127, 88 },
			["Tail|razorfen"] = { 6, 8, 127, 84 },
			["Talbyfirst|shekzeer"] = { 9, 5, 55, 880 },
			["Biggestegoeu|shekzeer"] = { 6, 7, -63, 928 },
			["Savexx|shekzeer"] = { 5, 8, 11, 946 },
			["Dmforboost|garalon"] = { 6, 6, 127, 88 },
			["Shoe|shekzeer"] = { 6, 6, 127, 88 },
			["Abdiwallahi|shekzeer"] = { 8, 3, 45, 766 },
			["Madapasaax|shekzeer"] = { 6, 5, -67, 946 },
			["Taillung|shekzeer"] = { 6, 5, -63, 1036 },
			["Brazqrx|shekzeer"] = { 5, 5, 8, 1065 },
			["Frannkytv|shekzeer"] = { 1, 8, -69, 961 },
			["Myk|shekzeer"] = { 1, 6, -34, 970 },
			["Jaakùx|shekzeer"] = { 3, 3, 55, 855 },
			["Judithx|shekzeer"] = { 3, 3, -4, 856 },
			["Karnex|shekzeer"] = { 2, 4, -27, 946 },
			["Derxibro|shekzeer"] = { 2, 3, -23, 1077 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 32, 1122 },
			["Sixpackpeute|shekzeer"] = { 1, 4, 18, 969 },
			["Chakrasan|shekzeer"] = { 2, 0, 29, 894 },
			["Heyblinkin|shekzeer"] = { 2, 0, 33, 899 },
			["Smashbangz|shekzeer"] = { 0, 2, -12, 1050 },
			["Commitment|shekzeer"] = { 0, 1, -7, 1033 },
			["Hapless|everlook"] = { 1, 0, 4, 79 },
			["Jrabbit|shekzeer"] = { 0, 1, -2, 946 },
			["Keyoo|shekzeer"] = { 0, 1, -5, 1222 },
			["Warox|shekzeer"] = { 0, 1, 0, 955 },
			["Yhwatch|shekzeer"] = { 1, 0, 6, 1061 },
			["Вполпинка|flamegor"] = { 1, 0, 4, 79 },
		},
	},
}

