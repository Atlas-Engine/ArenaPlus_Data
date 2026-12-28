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
	built = 1798423226,
	builtText = "2026-12-27 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 2, 21, 107 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 91 },
			["Icantrap|shekzeer"] = { 2, 0, 25, 166 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 107 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 6, 7, 107 },
			["Brazqrx|shekzeer"] = { 3, 3, 5, 348 },
			["Icantrap|shekzeer"] = { 2, 4, 11, 166 },
			["Karnex|shekzeer"] = { 3, 3, -3, 346 },
			["Keyoo|shekzeer"] = { 3, 3, 14, 346 },
			["Алыйсокол|flamegor"] = { 3, 3, -1, 348 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 91 },
			["Critlølxy|everlook"] = { 2, 0, 4, 259 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 235 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 219 },
			["Zipzipzapzap|shekzeer"] = { 2, 0, 4, 256 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 107 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 6, 7, 107 },
			["Brazqrx|shekzeer"] = { 3, 3, 5, 348 },
			["Icantrap|shekzeer"] = { 2, 4, 11, 166 },
			["Karnex|shekzeer"] = { 3, 3, -3, 346 },
			["Keyoo|shekzeer"] = { 3, 3, 14, 346 },
			["Алыйсокол|flamegor"] = { 3, 3, -1, 348 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 91 },
			["Critlølxy|everlook"] = { 2, 0, 4, 259 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 235 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 219 },
			["Zipzipzapzap|shekzeer"] = { 2, 0, 4, 256 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 107 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 6, 7, 107 },
			["Brazqrx|shekzeer"] = { 3, 3, 5, 348 },
			["Icantrap|shekzeer"] = { 2, 4, 11, 166 },
			["Karnex|shekzeer"] = { 3, 3, -3, 346 },
			["Keyoo|shekzeer"] = { 3, 3, 14, 346 },
			["Алыйсокол|flamegor"] = { 3, 3, -1, 348 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 91 },
			["Critlølxy|everlook"] = { 2, 0, 4, 259 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 235 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 219 },
			["Zipzipzapzap|shekzeer"] = { 2, 0, 4, 256 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 107 },
		},
	},
}

