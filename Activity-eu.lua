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
	built = 1798869624,
	builtText = "2027-01-02 01:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 8, 2, 27, 14 },
			["Dmforboost|garalon"] = { 1, 1, 9, 45 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 45 },
			["Shoe|shekzeer"] = { 1, 1, 8, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 8, 2, 27, 14 },
			["Dmforboost|garalon"] = { 1, 1, 9, 45 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 45 },
			["Shoe|shekzeer"] = { 1, 1, 8, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 8, 2, 27, 14 },
			["Ròèls|shekzeer"] = { 5, 3, 24, 329 },
			["Talbyfirst|shekzeer"] = { 5, 3, 48, 328 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 225 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 310 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 309 },
			["Knouckouds|auberdine"] = { 2, 2, -7, 225 },
			["Dmforboost|garalon"] = { 1, 1, 9, 45 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 45 },
			["Shoe|shekzeer"] = { 1, 1, 8, 45 },
			["Zhili|hoptallus"] = { 0, 2, 0, 225 },
			["Вялыйхантер|flamegor"] = { 0, 1, 0, 326 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 329 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 411 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 488 },
			["Тюбик|flamegor"] = { 4, 8, 0, 488 },
			["Schaefchen|shekzeer"] = { 8, 2, 27, 14 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 328 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 613 },
			["Karnex|shekzeer"] = { 7, 1, 37, 585 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 480 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 405 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 399 },
			["Commitment|shekzeer"] = { 1, 5, -7, 442 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 423 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 399 },
			["Ilir|everlook"] = { 2, 4, -17, 405 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 225 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 225 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 310 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 309 },
			["Synci|shekzeer"] = { 2, 4, -17, 453 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 378 },
			["Zhili|hoptallus"] = { 1, 5, 16, 225 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 326 },
			["Kream|shekzeer"] = { 4, 1, 22, 405 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 463 },
			["Mythrugun|garalon"] = { 0, 4, -12, 550 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 550 },
			["Dmforboost|garalon"] = { 1, 1, 9, 45 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 45 },
			["Shoe|shekzeer"] = { 1, 1, 8, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 329 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 411 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 480 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 488 },
			["Тюбик|flamegor"] = { 4, 8, 0, 488 },
			["Schaefchen|shekzeer"] = { 8, 2, 27, 14 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 328 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 613 },
			["Karnex|shekzeer"] = { 7, 1, 37, 585 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 405 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 399 },
			["Commitment|shekzeer"] = { 1, 5, -7, 442 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 423 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 399 },
			["Ilir|everlook"] = { 2, 4, -17, 405 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 225 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 225 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 310 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 309 },
			["Synci|shekzeer"] = { 2, 4, -17, 453 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 378 },
			["Zhili|hoptallus"] = { 1, 5, 16, 225 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 326 },
			["Kream|shekzeer"] = { 4, 1, 22, 405 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 463 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 889 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 888 },
			["Mythrugun|garalon"] = { 0, 4, -12, 550 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 550 },
			["Dmforboost|garalon"] = { 1, 1, 9, 45 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 45 },
			["Shoe|shekzeer"] = { 1, 1, 8, 45 },
		},
	},
}

