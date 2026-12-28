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
	built = 1798498821,
	builtText = "2026-12-28 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 15, 1, 60, 14 },
			["Srtx|shekzeer"] = { 15, 1, 66, 5 },
			["Listerine|shekzeer"] = { 1, 9, -13, 11 },
			["Toxicelitist|shekzeer"] = { 1, 9, -13, 14 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 15, 1, 60, 14 },
			["Srtx|shekzeer"] = { 15, 1, 66, 5 },
			["Listerine|shekzeer"] = { 1, 9, -13, 11 },
			["Toxicelitist|shekzeer"] = { 1, 9, -13, 14 },
			["Challedge|garalon"] = { 0, 6, -27, 111 },
			["Elimia|garalon"] = { 0, 6, -27, 113 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 15, 1, 60, 14 },
			["Srtx|shekzeer"] = { 15, 1, 66, 5 },
			["Listerine|shekzeer"] = { 1, 9, -13, 11 },
			["Toxicelitist|shekzeer"] = { 1, 9, -13, 14 },
			["Challedge|garalon"] = { 0, 6, -27, 111 },
			["Elimia|garalon"] = { 0, 6, -27, 113 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 15, 1, 60, 14 },
			["Srtx|shekzeer"] = { 15, 1, 66, 5 },
			["Listerine|shekzeer"] = { 1, 9, -13, 11 },
			["Toxicelitist|shekzeer"] = { 1, 9, -13, 14 },
			["Challedge|garalon"] = { 0, 6, -27, 111 },
			["Elimia|garalon"] = { 0, 6, -27, 113 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Doublecheese|shekzeer"] = { 15, 1, 60, 14 },
			["Srtx|shekzeer"] = { 15, 1, 66, 5 },
			["Listerine|shekzeer"] = { 1, 9, -13, 11 },
			["Toxicelitist|shekzeer"] = { 1, 9, -13, 14 },
			["Challedge|garalon"] = { 0, 6, -27, 111 },
			["Elimia|garalon"] = { 0, 6, -27, 113 },
			["Kream|shekzeer"] = { 2, 2, 21, 1367 },
			["Biggestegoeu|shekzeer"] = { 2, 0, 4, 1351 },
			["Icantrap|shekzeer"] = { 2, 0, 25, 1426 },
			["Цианидвектор|flamegor"] = { 0, 2, -4, 1367 },
		},
	},
}

