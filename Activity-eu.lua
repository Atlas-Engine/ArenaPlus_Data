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
	built = 1798902020,
	builtText = "2027-01-02 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 373 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 373 },
			["Shoe|shekzeer"] = { 19, 28, 55, 372 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 372 },
			["Azn|shekzeer"] = { 0, 9, -59, 509 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 373 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 373 },
			["Shoe|shekzeer"] = { 19, 28, 55, 372 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 372 },
			["Ròèls|shekzeer"] = { 9, 8, 24, 869 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 951 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 1028 },
			["Тюбик|flamegor"] = { 4, 8, 0, 1028 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 868 },
			["Azn|shekzeer"] = { 0, 9, -59, 509 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 1153 },
			["Karnex|shekzeer"] = { 7, 1, 37, 1125 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 1020 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 945 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 939 },
			["Commitment|shekzeer"] = { 1, 5, -7, 982 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 963 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 939 },
			["Ilir|everlook"] = { 2, 4, -17, 945 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 765 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 765 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 850 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 849 },
			["Synci|shekzeer"] = { 2, 4, -17, 993 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 918 },
			["Zhili|hoptallus"] = { 1, 5, 16, 765 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 866 },
			["Kream|shekzeer"] = { 4, 1, 22, 945 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 1003 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 1429 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 1428 },
			["Mythrugun|garalon"] = { 0, 4, -12, 1090 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 1090 },
		},
	},
}

