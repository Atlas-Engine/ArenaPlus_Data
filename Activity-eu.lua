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
	built = 1798884035,
	builtText = "2027-01-02 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 21, 24, 77, 74 },
			["Mgrllmgrlrr|shekzeer"] = { 16, 29, -77, 74 },
			["Shoe|shekzeer"] = { 18, 27, 47, 73 },
			["Schaefchen|shekzeer"] = { 28, 0, 136, 73 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 74 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 74 },
			["Shoe|shekzeer"] = { 19, 28, 55, 73 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 73 },
			["Azn|shekzeer"] = { 0, 9, -59, 209 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 74 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 74 },
			["Shoe|shekzeer"] = { 19, 28, 55, 73 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 73 },
			["Ròèls|shekzeer"] = { 9, 8, 24, 569 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 651 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 568 },
			["Azn|shekzeer"] = { 0, 9, -59, 209 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 646 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 639 },
			["Commitment|shekzeer"] = { 1, 5, -7, 682 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 639 },
			["Ilir|everlook"] = { 2, 4, -17, 646 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 466 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 466 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 550 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 550 },
			["Synci|shekzeer"] = { 2, 4, -17, 694 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 619 },
			["Zhili|hoptallus"] = { 1, 5, 16, 466 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 566 },
			["Kream|shekzeer"] = { 4, 1, 22, 646 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 703 },
			["Dorbluchees|shekzeer"] = { 2, 2, 5, 664 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 74 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 74 },
			["Shoe|shekzeer"] = { 19, 28, 55, 73 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 73 },
			["Ròèls|shekzeer"] = { 9, 8, 24, 569 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 651 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 720 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 728 },
			["Тюбик|flamegor"] = { 4, 8, 0, 728 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 568 },
			["Azn|shekzeer"] = { 0, 9, -59, 209 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 853 },
			["Karnex|shekzeer"] = { 7, 1, 37, 826 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 646 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 639 },
			["Commitment|shekzeer"] = { 1, 5, -7, 682 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 664 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 639 },
			["Ilir|everlook"] = { 2, 4, -17, 646 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 466 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 466 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 550 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 550 },
			["Synci|shekzeer"] = { 2, 4, -17, 694 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 619 },
			["Zhili|hoptallus"] = { 1, 5, 16, 466 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 566 },
			["Kream|shekzeer"] = { 4, 1, 22, 646 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 703 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 1129 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 1128 },
			["Mythrugun|garalon"] = { 0, 4, -12, 791 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 790 },
		},
	},
}

