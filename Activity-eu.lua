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
	built = 1798430423,
	builtText = "2026-12-27 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 2, 21, 227 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 211 },
			["Icantrap|shekzeer"] = { 2, 0, 25, 286 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 355 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 339 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 227 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 6, 7, 227 },
			["Brazqrx|shekzeer"] = { 3, 3, 5, 468 },
			["Icantrap|shekzeer"] = { 2, 4, 11, 286 },
			["Karnex|shekzeer"] = { 3, 3, -3, 466 },
			["Keyoo|shekzeer"] = { 3, 3, 14, 466 },
			["Алыйсокол|flamegor"] = { 3, 3, -1, 468 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 211 },
			["Critlølxy|everlook"] = { 2, 0, 4, 379 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 355 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 339 },
			["Zipzipzapzap|shekzeer"] = { 2, 0, 4, 376 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 227 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 6, 7, 227 },
			["Brazqrx|shekzeer"] = { 3, 3, 5, 468 },
			["Icantrap|shekzeer"] = { 2, 4, 11, 286 },
			["Karnex|shekzeer"] = { 3, 3, -3, 466 },
			["Keyoo|shekzeer"] = { 3, 3, 14, 466 },
			["Алыйсокол|flamegor"] = { 3, 3, -1, 468 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 211 },
			["Critlølxy|everlook"] = { 2, 0, 4, 379 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 355 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 339 },
			["Zipzipzapzap|shekzeer"] = { 2, 0, 4, 376 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 227 },
		},
	},
}

