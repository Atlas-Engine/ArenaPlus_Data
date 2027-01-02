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
	built = 1798848024,
	builtText = "2027-01-01 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 51 },
			["Ròèls|shekzeer"] = { 4, 5, 0, 45 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 45 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 39 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 39 },
			["Ilir|everlook"] = { 2, 4, -17, 45 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 18 },
			["Kream|shekzeer"] = { 4, 1, 22, 45 },
			["Zhili|hoptallus"] = { 1, 3, 16, 45 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 45 },
			["Talbyfirst|shekzeer"] = { 0, 2, -8, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 51 },
			["Ròèls|shekzeer"] = { 4, 5, 0, 45 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 120 },
			["Пивнаяшлёндр|flamegor"] = { 3, 5, -1, 128 },
			["Тюбик|flamegor"] = { 3, 5, 4, 128 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 45 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 39 },
			["Commitment|shekzeer"] = { 1, 5, -7, 82 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 39 },
			["Ilir|everlook"] = { 2, 4, -17, 45 },
			["Synci|shekzeer"] = { 2, 4, -17, 93 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 18 },
			["Kream|shekzeer"] = { 4, 1, 22, 45 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 103 },
			["Dorbluchees|shekzeer"] = { 2, 2, 5, 63 },
			["Zhili|hoptallus"] = { 1, 3, 16, 45 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 45 },
			["Talbyfirst|shekzeer"] = { 0, 2, -8, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 51 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 128 },
			["Тюбик|flamegor"] = { 4, 8, 0, 128 },
			["Ròèls|shekzeer"] = { 4, 5, 0, 45 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 253 },
			["Karnex|shekzeer"] = { 7, 1, 37, 225 },
			["Вялыйхант|flamegor"] = { 1, 7, -37, 120 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 45 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 39 },
			["Commitment|shekzeer"] = { 1, 5, -7, 82 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 63 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 39 },
			["Ilir|everlook"] = { 2, 4, -17, 45 },
			["Synci|shekzeer"] = { 2, 4, -17, 93 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 18 },
			["Kream|shekzeer"] = { 4, 1, 22, 45 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 103 },
			["Mythrugun|garalon"] = { 0, 4, -12, 190 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 190 },
			["Zhili|hoptallus"] = { 1, 3, 16, 45 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 45 },
			["Talbyfirst|shekzeer"] = { 0, 2, -8, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 51 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 120 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 128 },
			["Тюбик|flamegor"] = { 4, 8, 0, 128 },
			["Ròèls|shekzeer"] = { 4, 5, 0, 45 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 253 },
			["Karnex|shekzeer"] = { 7, 1, 37, 225 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 45 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 39 },
			["Commitment|shekzeer"] = { 1, 5, -7, 82 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 63 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 39 },
			["Ilir|everlook"] = { 2, 4, -17, 45 },
			["Synci|shekzeer"] = { 2, 4, -17, 93 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 18 },
			["Kream|shekzeer"] = { 4, 1, 22, 45 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 103 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 529 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 528 },
			["Mythrugun|garalon"] = { 0, 4, -12, 190 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 190 },
			["Zhili|hoptallus"] = { 1, 3, 16, 45 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 45 },
			["Talbyfirst|shekzeer"] = { 0, 2, -8, 45 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 15, 1, 32, 51 },
			["Вялыйхант|flamegor"] = { 3, 9, -15, 120 },
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 128 },
			["Тюбик|flamegor"] = { 4, 8, 0, 128 },
			["Ròèls|shekzeer"] = { 4, 5, 0, 45 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 253 },
			["Karnex|shekzeer"] = { 7, 1, 37, 225 },
			["Brazqrx|shekzeer"] = { 4, 3, 22, 45 },
			["Cavitonnee|everlook"] = { 5, 1, 5, 39 },
			["Commitment|shekzeer"] = { 1, 5, -7, 82 },
			["Dorbluchees|shekzeer"] = { 3, 3, 11, 63 },
			["Fiftyzen|everlook"] = { 5, 1, 5, 39 },
			["Ilir|everlook"] = { 2, 4, -17, 45 },
			["Synci|shekzeer"] = { 2, 4, -17, 93 },
			["Woodsboro|auberdine"] = { 3, 3, -5, 18 },
			["Kream|shekzeer"] = { 4, 1, 22, 45 },
			["Цианидвектор|flamegor"] = { 4, 1, 18, 103 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 529 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 528 },
			["Mythrugun|garalon"] = { 0, 4, -12, 190 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 190 },
			["Zhili|hoptallus"] = { 1, 3, 16, 45 },
			["Knouckouds|auberdine"] = { 1, 1, 2, 45 },
			["Talbyfirst|shekzeer"] = { 0, 2, -8, 45 },
		},
	},
}

