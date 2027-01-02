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
	built = 1798876827,
	builtText = "2027-01-02 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 8, 2, 27, 134 },
			["Azn|shekzeer"] = { 0, 9, -59, 89 },
			["Dmforboost|garalon"] = { 1, 1, 9, 165 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 165 },
			["Shoe|shekzeer"] = { 1, 1, 8, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 8, 2, 27, 134 },
			["Azn|shekzeer"] = { 0, 9, -59, 89 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 345 },
			["Knouckouds|auberdine"] = { 2, 2, -7, 345 },
			["Dmforboost|garalon"] = { 1, 1, 9, 165 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 165 },
			["Shoe|shekzeer"] = { 1, 1, 8, 165 },
			["Zhili|hoptallus"] = { 0, 2, 0, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 449 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 531 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 608 },
			["Schaefchen|shekzeer"] = { 8, 2, 27, 134 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 448 },
			["Azn|shekzeer"] = { 0, 9, -59, 89 },
			["Karnex|shekzeer"] = { 7, 1, 37, 705 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 600 },
			["Тюбик|flamegor"] = { 3, 5, 4, 608 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 525 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 519 },
			["Commitment|shekzeer"] = { 1, 5, -7, 562 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 543 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 519 },
			["Ilir|everlook"] = { 2, 4, -17, 525 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 345 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 345 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 430 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 430 },
			["Synci|shekzeer"] = { 2, 4, -17, 573 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 498 },
			["Zhili|hoptallus"] = { 1, 5, 16, 345 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 446 },
			["Kream|shekzeer"] = { 4, 1, 22, 525 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 583 },
			["Mythrugun|garalon"] = { 0, 4, -12, 670 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 670 },
			["Dmforboost|garalon"] = { 1, 1, 9, 165 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 165 },
			["Shoe|shekzeer"] = { 1, 1, 8, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 449 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 531 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 600 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 608 },
			["Тюбик|flamegor"] = { 4, 8, 0, 608 },
			["Schaefchen|shekzeer"] = { 8, 2, 27, 134 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 448 },
			["Azn|shekzeer"] = { 0, 9, -59, 89 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 733 },
			["Karnex|shekzeer"] = { 7, 1, 37, 705 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 525 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 519 },
			["Commitment|shekzeer"] = { 1, 5, -7, 562 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 543 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 519 },
			["Ilir|everlook"] = { 2, 4, -17, 525 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 345 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 345 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 430 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 430 },
			["Synci|shekzeer"] = { 2, 4, -17, 573 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 498 },
			["Zhili|hoptallus"] = { 1, 5, 16, 345 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 446 },
			["Kream|shekzeer"] = { 4, 1, 22, 525 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 583 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 1009 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 1008 },
			["Mythrugun|garalon"] = { 0, 4, -12, 670 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 670 },
			["Dmforboost|garalon"] = { 1, 1, 9, 165 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 165 },
			["Shoe|shekzeer"] = { 1, 1, 8, 165 },
		},
	},
}

