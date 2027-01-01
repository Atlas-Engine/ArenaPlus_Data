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
	built = 1798840821,
	builtText = "2027-01-01 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Пивнаяшлёндр|flamegor"] = { 3, 5, -1, 8 },
			["Тюбик|flamegor"] = { 3, 5, 4, 8 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 8 },
			["Тюбик|flamegor"] = { 4, 8, 0, 8 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 133 },
			["Karnex|shekzeer"] = { 7, 1, 37, 105 },
			["Mythrugun|garalon"] = { 0, 4, -12, 70 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 70 },
			["Dorbluchees|shekzeer"] = { 1, 1, 6, 70 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 8 },
			["Тюбик|flamegor"] = { 4, 8, 0, 8 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 133 },
			["Karnex|shekzeer"] = { 7, 1, 37, 105 },
			["Mythrugun|garalon"] = { 0, 4, -12, 70 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 70 },
			["Dorbluchees|shekzeer"] = { 1, 1, 6, 70 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 8 },
			["Тюбик|flamegor"] = { 4, 8, 0, 8 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 133 },
			["Karnex|shekzeer"] = { 7, 1, 37, 105 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 409 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 408 },
			["Mythrugun|garalon"] = { 0, 4, -12, 70 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 70 },
			["Вялыйхант|flamegor"] = { 2, 2, 22, 422 },
			["Dorbluchees|shekzeer"] = { 1, 1, 6, 70 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Пивнаяшлёндр|flamegor"] = { 4, 8, -11, 8 },
			["Тюбик|flamegor"] = { 4, 8, 0, 8 },
			["Derxibro|shekzeer"] = { 7, 1, 32, 133 },
			["Karnex|shekzeer"] = { 7, 1, 37, 105 },
			["Archïchouett|shekzeer"] = { 2, 2, 39, 409 },
			["Kîdneyshot|shekzeer"] = { 2, 2, 39, 408 },
			["Mythrugun|garalon"] = { 0, 4, -12, 70 },
			["Tsukuyommi|garalon"] = { 0, 4, -12, 70 },
			["Вялыйхант|flamegor"] = { 2, 2, 22, 422 },
			["Dorbluchees|shekzeer"] = { 1, 1, 6, 70 },
		},
	},
}

