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
	built = 1798873233,
	builtText = "2027-01-02 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 0, 9, -59, 29 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 8, 2, 27, 74 },
			["Azn|shekzeer"] = { 0, 9, -59, 29 },
			["Dmforboost|garalon"] = { 1, 1, 9, 106 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 106 },
			["Shoe|shekzeer"] = { 1, 1, 8, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 8, 2, 27, 74 },
			["Azn|shekzeer"] = { 0, 9, -59, 29 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 286 },
			["Knouckouds|auberdine"] = { 2, 2, -7, 286 },
			["Dmforboost|garalon"] = { 1, 1, 9, 106 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 106 },
			["Shoe|shekzeer"] = { 1, 1, 8, 106 },
			["Zhili|hoptallus"] = { 0, 2, 0, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 389 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 471 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 548 },
			["Тюбик|flamegor"] = { 4, 8, 0, 548 },
			["Schaefchen|shekzeer"] = { 8, 2, 27, 74 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 388 },
			["Azn|shekzeer"] = { 0, 9, -59, 29 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 673 },
			["Karnex|shekzeer"] = { 7, 1, 37, 646 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 540 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 466 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 459 },
			["Commitment|shekzeer"] = { 1, 5, -7, 502 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 484 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 459 },
			["Ilir|everlook"] = { 2, 4, -17, 466 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 286 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 286 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 370 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 370 },
			["Synci|shekzeer"] = { 2, 4, -17, 514 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 439 },
			["Zhili|hoptallus"] = { 1, 5, 16, 286 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 386 },
			["Kream|shekzeer"] = { 4, 1, 22, 466 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 523 },
			["Mythrugun|garalon"] = { 0, 4, -12, 611 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 610 },
			["Dmforboost|garalon"] = { 1, 1, 9, 106 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 106 },
			["Shoe|shekzeer"] = { 1, 1, 8, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 389 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 471 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 540 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 548 },
			["Тюбик|flamegor"] = { 4, 8, 0, 548 },
			["Schaefchen|shekzeer"] = { 8, 2, 27, 74 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 388 },
			["Azn|shekzeer"] = { 0, 9, -59, 29 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 673 },
			["Karnex|shekzeer"] = { 7, 1, 37, 646 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 466 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 459 },
			["Commitment|shekzeer"] = { 1, 5, -7, 502 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 484 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 459 },
			["Ilir|everlook"] = { 2, 4, -17, 466 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 286 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 286 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 370 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 370 },
			["Synci|shekzeer"] = { 2, 4, -17, 514 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 439 },
			["Zhili|hoptallus"] = { 1, 5, 16, 286 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 386 },
			["Kream|shekzeer"] = { 4, 1, 22, 466 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 523 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 949 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 948 },
			["Mythrugun|garalon"] = { 0, 4, -12, 611 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 610 },
			["Dmforboost|garalon"] = { 1, 1, 9, 106 },
			["Mgrllmgrlrr|shekzeer"] = { 1, 1, -1, 106 },
			["Shoe|shekzeer"] = { 1, 1, 8, 106 },
		},
	},
}

