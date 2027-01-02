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
	built = 1798855219,
	builtText = "2027-01-01 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 89 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 171 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 88 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 165 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 159 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 159 },
			["Ilir|everlook"] = { 2, 4, -17, 165 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 70 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 69 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 138 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 86 },
			["Kream|shekzeer"] = { 4, 1, 22, 165 },
			["Zhili|hoptallus"] = { 1, 3, 16, 165 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 89 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 171 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 248 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 88 },
			["Karnex|shekzeer"] = { 7, 1, 37, 345 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 240 },
			["Тюбик|flamegor"] = { 3, 5, 4, 248 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 165 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 159 },
			["Commitment|shekzeer"] = { 1, 5, -7, 202 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 183 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 159 },
			["Ilir|everlook"] = { 2, 4, -17, 165 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 70 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 69 },
			["Synci|shekzeer"] = { 2, 4, -17, 213 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 138 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 86 },
			["Kream|shekzeer"] = { 4, 1, 22, 165 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 223 },
			["Mythrugun|garalon"] = { 0, 4, -12, 310 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 310 },
			["Zhili|hoptallus"] = { 1, 3, 16, 165 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 165 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 89 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 171 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 240 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 248 },
			["Тюбик|flamegor"] = { 4, 8, 0, 248 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 88 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 373 },
			["Karnex|shekzeer"] = { 7, 1, 37, 345 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 165 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 159 },
			["Commitment|shekzeer"] = { 1, 5, -7, 202 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 183 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 159 },
			["Ilir|everlook"] = { 2, 4, -17, 165 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 70 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 69 },
			["Synci|shekzeer"] = { 2, 4, -17, 213 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 138 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 86 },
			["Kream|shekzeer"] = { 4, 1, 22, 165 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 223 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 649 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 648 },
			["Mythrugun|garalon"] = { 0, 4, -12, 310 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 310 },
			["Zhili|hoptallus"] = { 1, 3, 16, 165 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 165 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 89 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 171 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 240 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 248 },
			["Тюбик|flamegor"] = { 4, 8, 0, 248 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 88 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 373 },
			["Karnex|shekzeer"] = { 7, 1, 37, 345 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 165 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 159 },
			["Commitment|shekzeer"] = { 1, 5, -7, 202 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 183 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 159 },
			["Ilir|everlook"] = { 2, 4, -17, 165 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 70 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 69 },
			["Synci|shekzeer"] = { 2, 4, -17, 213 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 138 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 86 },
			["Kream|shekzeer"] = { 4, 1, 22, 165 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 223 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 649 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 648 },
			["Mythrugun|garalon"] = { 0, 4, -12, 310 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 310 },
			["Zhili|hoptallus"] = { 1, 3, 16, 165 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 165 },
		},
	},
}

