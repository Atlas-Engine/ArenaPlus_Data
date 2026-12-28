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
	built = 1798452022,
	builtText = "2026-12-28 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 2, 21, 587 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 571 },
			["Icantrap|shekzeer"] = { 2, 0, 25, 646 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 715 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 699 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Kream|shekzeer"] = { 2, 6, 7, 587 },
			["Brazqrx|shekzeer"] = { 3, 3, 5, 828 },
			["Icantrap|shekzeer"] = { 2, 4, 11, 646 },
			["Karnex|shekzeer"] = { 3, 3, -3, 826 },
			["Keyoo|shekzeer"] = { 3, 3, 14, 826 },
			["Алыйсокол|flamegor"] = { 3, 3, -1, 828 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 571 },
			["Critlølxy|everlook"] = { 2, 0, 4, 739 },
			["Ròèls|shekzeer"] = { 2, 0, 10, 715 },
			["Talbyfirst|shekzeer"] = { 2, 0, 15, 699 },
			["Zipzipzapzap|shekzeer"] = { 2, 0, 4, 736 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 587 },
		},
	},
}

