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
	built = 1798894821,
	builtText = "2027-01-02 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 21, 24, 77, 253 },
			["Mgrllmgrlrr|shekzeer"] = { 16, 29, -77, 253 },
			["Shoe|shekzeer"] = { 18, 27, 47, 252 },
			["Schaefchen|shekzeer"] = { 28, 0, 136, 252 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 253 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 253 },
			["Shoe|shekzeer"] = { 19, 28, 55, 252 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 252 },
			["Azn|shekzeer"] = { 0, 9, -59, 389 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 645 },
			["Knouckouds|auberdine"] = { 2, 2, -7, 645 },
			["Zhili|hoptallus"] = { 0, 2, 0, 645 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 253 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 253 },
			["Shoe|shekzeer"] = { 19, 28, 55, 252 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 252 },
			["Ròèls|shekzeer"] = { 9, 8, 24, 749 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 831 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 900 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 908 },
			["Тюбик|flamegor"] = { 4, 8, 0, 908 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 748 },
			["Azn|shekzeer"] = { 0, 9, -59, 389 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 1033 },
			["Karnex|shekzeer"] = { 7, 1, 37, 1005 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 825 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 819 },
			["Commitment|shekzeer"] = { 1, 5, -7, 862 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 843 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 819 },
			["Ilir|everlook"] = { 2, 4, -17, 825 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 645 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 645 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 730 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 729 },
			["Synci|shekzeer"] = { 2, 4, -17, 873 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 798 },
			["Zhili|hoptallus"] = { 1, 5, 16, 645 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 746 },
			["Kream|shekzeer"] = { 4, 1, 22, 825 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 883 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 1309 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 1308 },
			["Mythrugun|garalon"] = { 0, 4, -12, 970 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 970 },
		},
	},
}

