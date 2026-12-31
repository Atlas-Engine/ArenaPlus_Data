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
	built = 1798707625,
	builtText = "2026-12-31 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 17, 23, 14, 29 },
			["Shoe|shekzeer"] = { 17, 23, 8, 29 },
			["Mgrllmgrlrr|shekzeer"] = { 8, 0, 86, 30 },
			["Schaefchen|shekzeer"] = { 8, 0, 54, 30 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 17, 23, 14, 29 },
			["Shoe|shekzeer"] = { 17, 23, 8, 29 },
			["Mgrllmgrlrr|shekzeer"] = { 23, 11, 155, 30 },
			["Azn|shekzeer"] = { 11, 17, -94, 72 },
			["Schaefchen|shekzeer"] = { 12, 0, 82, 30 },
			["Tail|razorfen"] = { 0, 6, -47, 72 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 17, 23, 14, 29 },
			["Shoe|shekzeer"] = { 17, 23, 8, 29 },
			["Mgrllmgrlrr|shekzeer"] = { 23, 11, 155, 30 },
			["Azn|shekzeer"] = { 11, 17, -94, 72 },
			["Schaefchen|shekzeer"] = { 12, 0, 82, 30 },
			["Tail|razorfen"] = { 0, 6, -47, 72 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 17, 23, 14, 29 },
			["Shoe|shekzeer"] = { 17, 23, 8, 29 },
			["Mgrllmgrlrr|shekzeer"] = { 23, 11, 155, 30 },
			["Azn|shekzeer"] = { 11, 17, -94, 72 },
			["Schaefchen|shekzeer"] = { 12, 0, 82, 30 },
			["Tail|razorfen"] = { 0, 6, -47, 72 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 25, 31, 59, 29 },
			["Shoe|shekzeer"] = { 25, 31, 45, 29 },
			["Mgrllmgrlrr|shekzeer"] = { 30, 19, 166, 30 },
			["Azn|shekzeer"] = { 19, 25, -139, 72 },
			["Schaefchen|shekzeer"] = { 12, 0, 82, 30 },
			["Tail|razorfen"] = { 0, 6, -47, 72 },
		},
	},
}

