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
	built = 1798704023,
	builtText = "2026-12-31 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mgrllmgrlrr|shekzeer"] = { 15, 11, 69, 37 },
			["Azn|shekzeer"] = { 0, 6, -65, 12 },
			["Tail|razorfen"] = { 0, 6, -47, 12 },
			["Schaefchen|shekzeer"] = { 4, 0, 28, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 11, 17, -94, 12 },
			["Mgrllmgrlrr|shekzeer"] = { 15, 11, 69, 37 },
			["Tail|razorfen"] = { 0, 6, -47, 12 },
			["Schaefchen|shekzeer"] = { 4, 0, 28, 38 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 11, 17, -94, 12 },
			["Mgrllmgrlrr|shekzeer"] = { 15, 11, 69, 37 },
			["Tail|razorfen"] = { 0, 6, -47, 12 },
			["Schaefchen|shekzeer"] = { 4, 0, 28, 38 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 11, 17, -94, 12 },
			["Mgrllmgrlrr|shekzeer"] = { 15, 11, 69, 37 },
			["Tail|razorfen"] = { 0, 6, -47, 12 },
			["Schaefchen|shekzeer"] = { 4, 0, 28, 38 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 21, 27, -154, 12 },
			["Mgrllmgrlrr|shekzeer"] = { 22, 19, 80, 37 },
			["Dmforboost|garalon"] = { 10, 10, 60, 1365 },
			["Shoe|shekzeer"] = { 10, 10, 50, 1365 },
			["Tail|razorfen"] = { 3, 8, -18, 12 },
			["Schaefchen|shekzeer"] = { 4, 0, 28, 38 },
		},
	},
}

