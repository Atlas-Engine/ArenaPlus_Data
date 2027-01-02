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
	built = 1798862419,
	builtText = "2027-01-01 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 0, 6, 0, 105 },
			["Knouckouds|auberdine"] = { 2, 2, -7, 105 },
			["Zhili|hoptallus"] = { 0, 2, 0, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 209 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 291 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 208 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 285 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 279 },
			["Commitment|shekzeer"] = { 1, 5, -7, 322 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 279 },
			["Ilir|everlook"] = { 2, 4, -17, 285 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 105 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 105 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 190 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 189 },
			["Synci|shekzeer"] = { 2, 4, -17, 333 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 258 },
			["Zhili|hoptallus"] = { 1, 5, 16, 105 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 206 },
			["Kream|shekzeer"] = { 4, 1, 22, 285 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 343 },
			["Dorbluchees|shekzeer"] = { 2, 2, 5, 303 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 209 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 291 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 368 },
			["Тюбик|flamegor"] = { 4, 8, 0, 368 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 208 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 493 },
			["Karnex|shekzeer"] = { 7, 1, 37, 465 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 360 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 285 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 279 },
			["Commitment|shekzeer"] = { 1, 5, -7, 322 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 303 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 279 },
			["Ilir|everlook"] = { 2, 4, -17, 285 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 105 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 105 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 190 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 189 },
			["Synci|shekzeer"] = { 2, 4, -17, 333 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 258 },
			["Zhili|hoptallus"] = { 1, 5, 16, 105 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 206 },
			["Kream|shekzeer"] = { 4, 1, 22, 285 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 343 },
			["Mythrugun|garalon"] = { 0, 4, -12, 430 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 430 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 209 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 291 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 360 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 368 },
			["Тюбик|flamegor"] = { 4, 8, 0, 368 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 208 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 493 },
			["Karnex|shekzeer"] = { 7, 1, 37, 465 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 285 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 279 },
			["Commitment|shekzeer"] = { 1, 5, -7, 322 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 303 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 279 },
			["Ilir|everlook"] = { 2, 4, -17, 285 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 105 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 105 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 190 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 189 },
			["Synci|shekzeer"] = { 2, 4, -17, 333 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 258 },
			["Zhili|hoptallus"] = { 1, 5, 16, 105 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 206 },
			["Kream|shekzeer"] = { 4, 1, 22, 285 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 343 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 769 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 768 },
			["Mythrugun|garalon"] = { 0, 4, -12, 430 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 430 },
		},
	},
}

