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
	built = 1798887619,
	builtText = "2027-01-02 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 21, 24, 77, 133 },
			["Mgrllmgrlrr|shekzeer"] = { 16, 29, -77, 133 },
			["Shoe|shekzeer"] = { 18, 27, 47, 132 },
			["Schaefchen|shekzeer"] = { 28, 0, 136, 132 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 133 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 133 },
			["Shoe|shekzeer"] = { 19, 28, 55, 132 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 132 },
			["Azn|shekzeer"] = { 0, 9, -59, 269 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 133 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 133 },
			["Shoe|shekzeer"] = { 19, 28, 55, 132 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 132 },
			["Ròèls|shekzeer"] = { 9, 8, 24, 629 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 711 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 628 },
			["Azn|shekzeer"] = { 0, 9, -59, 269 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 705 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 699 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 699 },
			["Ilir|everlook"] = { 2, 4, -17, 705 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 525 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 525 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 610 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 609 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 678 },
			["Zhili|hoptallus"] = { 1, 5, 16, 525 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 626 },
			["Kream|shekzeer"] = { 4, 1, 22, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 133 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 133 },
			["Shoe|shekzeer"] = { 19, 28, 55, 132 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 132 },
			["Ròèls|shekzeer"] = { 9, 8, 24, 629 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 711 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 780 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 788 },
			["Тюбик|flamegor"] = { 4, 8, 0, 788 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 628 },
			["Azn|shekzeer"] = { 0, 9, -59, 269 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 913 },
			["Karnex|shekzeer"] = { 7, 1, 37, 885 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 705 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 699 },
			["Commitment|shekzeer"] = { 1, 5, -7, 742 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 723 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 699 },
			["Ilir|everlook"] = { 2, 4, -17, 705 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 525 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 525 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 610 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 609 },
			["Synci|shekzeer"] = { 2, 4, -17, 753 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 678 },
			["Zhili|hoptallus"] = { 1, 5, 16, 525 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 626 },
			["Kream|shekzeer"] = { 4, 1, 22, 705 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 763 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 1189 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 1188 },
			["Mythrugun|garalon"] = { 0, 4, -12, 850 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 850 },
		},
	},
}

