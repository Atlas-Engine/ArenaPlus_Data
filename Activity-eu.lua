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
	built = 1798851622,
	builtText = "2027-01-01 08:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 5, 3, 24, 29 },
			["Talbyfirst|shekzeer"] = { 5, 3, 48, 28 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 9 },
			["Вялыйхантер|flamegor"] = { 0, 1, 0, 26 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 29 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 111 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 28 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 105 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 99 },
			["Commitment|shekzeer"] = { 1, 5, -7, 142 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 99 },
			["Ilir|everlook"] = { 2, 4, -17, 105 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 9 },
			["Synci|shekzeer"] = { 2, 4, -17, 153 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 78 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 26 },
			["Kream|shekzeer"] = { 4, 1, 22, 105 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 163 },
			["Dorbluchees|shekzeer"] = { 2, 2, 5, 123 },
			["Zhili|hoptallus"] = { 1, 3, 16, 105 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 29 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 111 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 188 },
			["Тюбик|flamegor"] = { 4, 8, 0, 188 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 28 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 313 },
			["Karnex|shekzeer"] = { 7, 1, 37, 285 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 180 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 105 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 99 },
			["Commitment|shekzeer"] = { 1, 5, -7, 142 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 123 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 99 },
			["Ilir|everlook"] = { 2, 4, -17, 105 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 9 },
			["Synci|shekzeer"] = { 2, 4, -17, 153 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 78 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 26 },
			["Kream|shekzeer"] = { 4, 1, 22, 105 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 163 },
			["Mythrugun|garalon"] = { 0, 4, -12, 250 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 250 },
			["Zhili|hoptallus"] = { 1, 3, 16, 105 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 105 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 29 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 111 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 180 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 188 },
			["Тюбик|flamegor"] = { 4, 8, 0, 188 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 28 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 313 },
			["Karnex|shekzeer"] = { 7, 1, 37, 285 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 105 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 99 },
			["Commitment|shekzeer"] = { 1, 5, -7, 142 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 123 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 99 },
			["Ilir|everlook"] = { 2, 4, -17, 105 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 9 },
			["Synci|shekzeer"] = { 2, 4, -17, 153 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 78 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 26 },
			["Kream|shekzeer"] = { 4, 1, 22, 105 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 163 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 589 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 588 },
			["Mythrugun|garalon"] = { 0, 4, -12, 250 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 250 },
			["Zhili|hoptallus"] = { 1, 3, 16, 105 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 105 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 29 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 111 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 180 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 188 },
			["Тюбик|flamegor"] = { 4, 8, 0, 188 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 28 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 313 },
			["Karnex|shekzeer"] = { 7, 1, 37, 285 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 105 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 99 },
			["Commitment|shekzeer"] = { 1, 5, -7, 142 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 123 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 99 },
			["Ilir|everlook"] = { 2, 4, -17, 105 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 9 },
			["Synci|shekzeer"] = { 2, 4, -17, 153 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 78 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 26 },
			["Kream|shekzeer"] = { 4, 1, 22, 105 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 163 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 589 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 588 },
			["Mythrugun|garalon"] = { 0, 4, -12, 250 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 250 },
			["Zhili|hoptallus"] = { 1, 3, 16, 105 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 105 },
		},
	},
}

