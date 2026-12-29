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
	built = 1798581627,
	builtText = "2026-12-29 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Icantrap|shekzeer"] = { 3, 5, 8, 22 },
			["Орешкикпивку|flamegor"] = { 2, 4, -25, 30 },
			["Тюбик|flamegor"] = { 2, 3, -12, 54 },
			["Kream|shekzeer"] = { 0, 3, -21, 54 },
			["Biggestegoeu|shekzeer"] = { 1, 0, 1, 54 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Icantrap|shekzeer"] = { 3, 5, 8, 22 },
			["Орешкикпивку|flamegor"] = { 2, 4, -25, 30 },
			["Тюбик|flamegor"] = { 2, 3, -12, 54 },
			["Kream|shekzeer"] = { 0, 3, -21, 54 },
			["Пивнаяшлёндр|flamegor"] = { 0, 2, -25, 91 },
			["Biggestegoeu|shekzeer"] = { 1, 0, 1, 54 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Icantrap|shekzeer"] = { 3, 5, 8, 22 },
			["Орешкикпивку|flamegor"] = { 2, 4, -25, 30 },
			["Тюбик|flamegor"] = { 2, 3, -12, 54 },
			["Kream|shekzeer"] = { 0, 3, -21, 54 },
			["Пивнаяшлёндр|flamegor"] = { 0, 2, -25, 91 },
			["Biggestegoeu|shekzeer"] = { 1, 0, 1, 54 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Icantrap|shekzeer"] = { 3, 5, 8, 22 },
			["Орешкикпивку|flamegor"] = { 2, 4, -25, 30 },
			["Тюбик|flamegor"] = { 2, 3, -12, 54 },
			["Kream|shekzeer"] = { 0, 3, -21, 54 },
			["Пивнаяшлёндр|flamegor"] = { 0, 2, -25, 91 },
			["Biggestegoeu|shekzeer"] = { 1, 0, 1, 54 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 15, 1, 60, 1394 },
			["Srtx|shekzeer"] = { 15, 1, 66, 1385 },
			["Listerine|shekzeer"] = { 1, 9, -13, 1392 },
			["Toxicelitist|shekzeer"] = { 1, 9, -13, 1394 },
			["Icantrap|shekzeer"] = { 3, 5, 8, 22 },
			["Орешкикпивку|flamegor"] = { 2, 4, -25, 30 },
			["Тюбик|flamegor"] = { 2, 3, -12, 54 },
			["Kream|shekzeer"] = { 0, 3, -21, 54 },
			["Пивнаяшлёндр|flamegor"] = { 0, 2, -25, 91 },
			["Biggestegoeu|shekzeer"] = { 1, 0, 1, 54 },
		},
	},
}

