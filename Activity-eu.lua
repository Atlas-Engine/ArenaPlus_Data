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
	built = 1798891223,
	builtText = "2027-01-02 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 21, 24, 77, 193 },
			["Mgrllmgrlrr|shekzeer"] = { 16, 29, -77, 193 },
			["Shoe|shekzeer"] = { 18, 27, 47, 192 },
			["Schaefchen|shekzeer"] = { 28, 0, 136, 192 },
			["Azn|shekzeer"] = { 0, 9, -59, 329 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 193 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 193 },
			["Shoe|shekzeer"] = { 19, 28, 55, 192 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 192 },
			["Azn|shekzeer"] = { 0, 9, -59, 329 },
			["Ròèls|shekzeer"] = { 5, 3, 24, 689 },
			["Talbyfirst|shekzeer"] = { 5, 3, 48, 688 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 585 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 670 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 669 },
			["Knouckouds|auberdine"] = { 2, 2, -7, 585 },
			["Zhili|hoptallus"] = { 0, 2, 0, 585 },
			["Вялыйхантер|flamegor"] = { 0, 1, 0, 686 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 25, 86, 193 },
			["Mgrllmgrlrr|shekzeer"] = { 17, 30, -78, 193 },
			["Shoe|shekzeer"] = { 19, 28, 55, 192 },
			["Schaefchen|shekzeer"] = { 36, 2, 163, 192 },
			["Ròèls|shekzeer"] = { 9, 8, 24, 689 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 771 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 840 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 848 },
			["Тюбик|flamegor"] = { 4, 8, 0, 848 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 688 },
			["Azn|shekzeer"] = { 0, 9, -59, 329 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 973 },
			["Karnex|shekzeer"] = { 7, 1, 37, 945 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 765 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 759 },
			["Commitment|shekzeer"] = { 1, 5, -7, 802 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 783 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 759 },
			["Ilir|everlook"] = { 2, 4, -17, 765 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 585 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 585 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 670 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 669 },
			["Synci|shekzeer"] = { 2, 4, -17, 813 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 738 },
			["Zhili|hoptallus"] = { 1, 5, 16, 585 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 686 },
			["Kream|shekzeer"] = { 4, 1, 22, 765 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 823 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 1249 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 1248 },
			["Mythrugun|garalon"] = { 0, 4, -12, 910 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 910 },
		},
	},
}

