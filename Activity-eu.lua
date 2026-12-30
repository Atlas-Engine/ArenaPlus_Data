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
	built = 1798632021,
	builtText = "2026-12-30 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 8, 8, -45, 166 },
			["Dmforboost|garalon"] = { 8, 8, 45, 165 },
			["Shoe|shekzeer"] = { 8, 8, 37, 165 },
			["Mgrllmgrlrr|shekzeer"] = { 7, 8, 11, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 10, 10, -60, 166 },
			["Dmforboost|garalon"] = { 10, 10, 60, 165 },
			["Shoe|shekzeer"] = { 10, 10, 50, 165 },
			["Mgrllmgrlrr|shekzeer"] = { 7, 8, 11, 166 },
			["Tail|razorfen"] = { 3, 2, 29, 221 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 10, 10, -60, 166 },
			["Dmforboost|garalon"] = { 10, 10, 60, 165 },
			["Shoe|shekzeer"] = { 10, 10, 50, 165 },
			["Mgrllmgrlrr|shekzeer"] = { 7, 8, 11, 166 },
			["Tail|razorfen"] = { 3, 2, 29, 221 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 10, 10, -60, 166 },
			["Dmforboost|garalon"] = { 10, 10, 60, 165 },
			["Shoe|shekzeer"] = { 10, 10, 50, 165 },
			["Icantrap|shekzeer"] = { 4, 11, 3, 789 },
			["Kream|shekzeer"] = { 4, 11, 0, 790 },
			["Mgrllmgrlrr|shekzeer"] = { 7, 8, 11, 166 },
			["Тюбик|flamegor"] = { 3, 8, -34, 838 },
			["Thepríest|mirage-raceway"] = { 6, 2, 35, 809 },
			["Biggestegoeu|shekzeer"] = { 5, 1, 5, 826 },
			["Орешкикпивку|flamegor"] = { 2, 4, -25, 870 },
			["Tail|razorfen"] = { 3, 2, 29, 221 },
			["Пивнаяшлёндр|flamegor"] = { 1, 4, -29, 807 },
		},
	},
}

