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
	built = 1798858820,
	builtText = "2027-01-01 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 0, 6, 0, 45 },
			["Knouckouds|auberdine"] = { 2, 2, -7, 45 },
			["Zhili|hoptallus"] = { 0, 2, 0, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 5, 3, 24, 149 },
			["Talbyfirst|shekzeer"] = { 5, 3, 48, 148 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 45 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 130 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 129 },
			["Knouckouds|auberdine"] = { 2, 2, -7, 45 },
			["Zhili|hoptallus"] = { 0, 2, 0, 45 },
			["Вялыйхантер|flamegor"] = { 0, 1, 0, 146 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 149 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 231 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 148 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 300 },
			["Пивнаяшлёндр|flamegor"] = { 3, 5, -1, 308 },
			["Тюбик|flamegor"] = { 3, 5, 4, 308 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 225 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 219 },
			["Commitment|shekzeer"] = { 1, 5, -7, 262 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 219 },
			["Ilir|everlook"] = { 2, 4, -17, 225 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 45 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 45 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 130 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 129 },
			["Synci|shekzeer"] = { 2, 4, -17, 273 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 198 },
			["Zhili|hoptallus"] = { 1, 5, 16, 45 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 146 },
			["Kream|shekzeer"] = { 4, 1, 22, 225 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 283 },
			["Dorbluchees|shekzeer"] = { 2, 2, 5, 243 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 149 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 231 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 308 },
			["Тюбик|flamegor"] = { 4, 8, 0, 308 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 148 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 433 },
			["Karnex|shekzeer"] = { 7, 1, 37, 405 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 300 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 225 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 219 },
			["Commitment|shekzeer"] = { 1, 5, -7, 262 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 243 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 219 },
			["Ilir|everlook"] = { 2, 4, -17, 225 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 45 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 45 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 130 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 129 },
			["Synci|shekzeer"] = { 2, 4, -17, 273 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 198 },
			["Zhili|hoptallus"] = { 1, 5, 16, 45 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 146 },
			["Kream|shekzeer"] = { 4, 1, 22, 225 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 283 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 709 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 708 },
			["Mythrugun|garalon"] = { 0, 4, -12, 370 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 370 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 149 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 231 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 300 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 308 },
			["Тюбик|flamegor"] = { 4, 8, 0, 308 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 148 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 433 },
			["Karnex|shekzeer"] = { 7, 1, 37, 405 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 225 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 219 },
			["Commitment|shekzeer"] = { 1, 5, -7, 262 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 243 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 219 },
			["Ilir|everlook"] = { 2, 4, -17, 225 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 45 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 45 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 130 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 129 },
			["Synci|shekzeer"] = { 2, 4, -17, 273 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 198 },
			["Zhili|hoptallus"] = { 1, 5, 16, 45 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 146 },
			["Kream|shekzeer"] = { 4, 1, 22, 225 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 283 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 709 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 708 },
			["Mythrugun|garalon"] = { 0, 4, -12, 370 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 370 },
		},
	},
}

