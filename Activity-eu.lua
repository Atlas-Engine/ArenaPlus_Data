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
	built = 1798426823,
	builtText = "2026-12-27 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 151 },
			["Kream|shekzeer"] = { 0, 2, -4, 167 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 167 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 6, 7, 167 },
			["Icantrap|shekzeer"] = { 2, 4, 11, 226 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 151 },
			["Critlølxy|everlook"] = { 2, 0, 4, 319 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 295 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 279 },
			["Zipzipzapzap|shekzeer"] = { 2, 0, 4, 316 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 167 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 6, 7, 167 },
			["Brazqrx|shekzeer"] = { 3, 3, 5, 408 },
			["Icantrap|shekzeer"] = { 2, 4, 11, 226 },
			["Karnex|shekzeer"] = { 3, 3, -3, 406 },
			["Keyoo|shekzeer"] = { 3, 3, 14, 406 },
			["Алыйсокол|flamegor"] = { 3, 3, -1, 408 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 151 },
			["Critlølxy|everlook"] = { 2, 0, 4, 319 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 295 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 279 },
			["Zipzipzapzap|shekzeer"] = { 2, 0, 4, 316 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 167 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 6, 7, 167 },
			["Brazqrx|shekzeer"] = { 3, 3, 5, 408 },
			["Icantrap|shekzeer"] = { 2, 4, 11, 226 },
			["Karnex|shekzeer"] = { 3, 3, -3, 406 },
			["Keyoo|shekzeer"] = { 3, 3, 14, 406 },
			["Алыйсокол|flamegor"] = { 3, 3, -1, 408 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 151 },
			["Critlølxy|everlook"] = { 2, 0, 4, 319 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 295 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 279 },
			["Zipzipzapzap|shekzeer"] = { 2, 0, 4, 316 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 167 },
		},
	},
}

