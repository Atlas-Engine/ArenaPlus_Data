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
	built = 1798880424,
	builtText = "2027-01-02 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 21, 24, 77, 13 },
			["Mgrllmgrlrr|shekzeer"] = { 16, 29, -77, 14 },
			["Shoe|shekzeer"] = { 18, 27, 47, 12 },
			["Schaefchen|shekzeer"] = { 28, 0, 136, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 21, 24, 77, 13 },
			["Mgrllmgrlrr|shekzeer"] = { 16, 29, -77, 14 },
			["Shoe|shekzeer"] = { 18, 27, 47, 12 },
			["Schaefchen|shekzeer"] = { 28, 0, 136, 12 },
			["Azn|shekzeer"] = { 0, 9, -59, 149 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 13 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 14 },
			["Shoe|shekzeer"] = { 19, 28, 55, 12 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 12 },
			["Azn|shekzeer"] = { 0, 9, -59, 149 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 13 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 14 },
			["Shoe|shekzeer"] = { 19, 28, 55, 12 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 12 },
			["Ròèls|shekzeer"] = { 9, 8, 24, 509 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 591 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 508 },
			["Azn|shekzeer"] = { 0, 9, -59, 149 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 660 },
			["Пивнаяшлёндр|flamegor"] = { 3, 5, -1, 668 },
			["Тюбик|flamegor"] = { 3, 5, 4, 668 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 585 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 579 },
			["Commitment|shekzeer"] = { 1, 5, -7, 622 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 579 },
			["Ilir|everlook"] = { 2, 4, -17, 585 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 405 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 405 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 490 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 489 },
			["Synci|shekzeer"] = { 2, 4, -17, 633 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 558 },
			["Zhili|hoptallus"] = { 1, 5, 16, 405 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 506 },
			["Kream|shekzeer"] = { 4, 1, 22, 585 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 643 },
			["Dorbluchees|shekzeer"] = { 2, 2, 5, 603 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 13 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 14 },
			["Shoe|shekzeer"] = { 19, 28, 55, 12 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 12 },
			["Ròèls|shekzeer"] = { 9, 8, 24, 509 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 591 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 660 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 668 },
			["Тюбик|flamegor"] = { 4, 8, 0, 668 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 508 },
			["Azn|shekzeer"] = { 0, 9, -59, 149 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 793 },
			["Karnex|shekzeer"] = { 7, 1, 37, 765 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 585 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 579 },
			["Commitment|shekzeer"] = { 1, 5, -7, 622 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 603 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 579 },
			["Ilir|everlook"] = { 2, 4, -17, 585 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 405 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 405 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 490 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 489 },
			["Synci|shekzeer"] = { 2, 4, -17, 633 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 558 },
			["Zhili|hoptallus"] = { 1, 5, 16, 405 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 506 },
			["Kream|shekzeer"] = { 4, 1, 22, 585 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 643 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 1069 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 1068 },
			["Mythrugun|garalon"] = { 0, 4, -12, 730 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 730 },
		},
	},
}

