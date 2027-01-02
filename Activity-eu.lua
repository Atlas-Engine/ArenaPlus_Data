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
	built = 1798866027,
	builtText = "2027-01-02 12:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Nightstream|hoptallus"] = { 0, 6, 0, 165 },
			["Knouckouds|auberdine"] = { 2, 2, -7, 165 },
			["Zhili|hoptallus"] = { 0, 2, 0, 165 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 269 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 351 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 268 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 345 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 339 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 339 },
			["Ilir|everlook"] = { 2, 4, -17, 345 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 165 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 165 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 250 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 250 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 318 },
			["Zhili|hoptallus"] = { 1, 5, 16, 165 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 266 },
			["Kream|shekzeer"] = { 4, 1, 22, 345 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 269 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 351 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 428 },
			["Тюбик|flamegor"] = { 4, 8, 0, 428 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 268 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 553 },
			["Karnex|shekzeer"] = { 7, 1, 37, 525 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 420 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 345 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 339 },
			["Commitment|shekzeer"] = { 1, 5, -7, 382 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 363 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 339 },
			["Ilir|everlook"] = { 2, 4, -17, 345 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 165 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 165 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 250 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 250 },
			["Synci|shekzeer"] = { 2, 4, -17, 393 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 318 },
			["Zhili|hoptallus"] = { 1, 5, 16, 165 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 266 },
			["Kream|shekzeer"] = { 4, 1, 22, 345 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 403 },
			["Mythrugun|garalon"] = { 0, 4, -12, 490 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 490 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ròèls|shekzeer"] = { 9, 8, 24, 269 },
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 351 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 420 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 428 },
			["Тюбик|flamegor"] = { 4, 8, 0, 428 },
			["Talbyfirst|shekzeer"] = { 5, 5, 40, 268 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 553 },
			["Karnex|shekzeer"] = { 7, 1, 37, 525 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 345 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 339 },
			["Commitment|shekzeer"] = { 1, 5, -7, 382 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 363 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 339 },
			["Ilir|everlook"] = { 2, 4, -17, 345 },
			["Knouckouds|auberdine"] = { 3, 3, -5, 165 },
			["Nightstream|hoptallus"] = { 0, 6, 0, 165 },
			["Prîestotp|shekzeer"] = { 4, 2, -1, 250 },
			["Sugarbear|shekzeer"] = { 4, 2, 31, 250 },
			["Synci|shekzeer"] = { 2, 4, -17, 393 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 318 },
			["Zhili|hoptallus"] = { 1, 5, 16, 165 },
			["Вялыйхантер|flamegor"] = { 0, 6, 0, 266 },
			["Kream|shekzeer"] = { 4, 1, 22, 345 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 403 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 829 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 828 },
			["Mythrugun|garalon"] = { 0, 4, -12, 490 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 490 },
		},
	},
}

