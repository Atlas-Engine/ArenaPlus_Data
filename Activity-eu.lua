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
	built = 1798624824,
	builtText = "2026-12-30 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 8, 8, -45, 46 },
			["Dmforboost|garalon"] = { 8, 8, 45, 45 },
			["Shoe|shekzeer"] = { 8, 8, 37, 45 },
			["Mgrllmgrlrr|shekzeer"] = { 7, 8, 11, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 10, 10, -60, 46 },
			["Dmforboost|garalon"] = { 10, 10, 60, 45 },
			["Shoe|shekzeer"] = { 10, 10, 50, 45 },
			["Mgrllmgrlrr|shekzeer"] = { 7, 8, 11, 46 },
			["Tail|razorfen"] = { 3, 2, 29, 101 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 10, 10, -60, 46 },
			["Dmforboost|garalon"] = { 10, 10, 60, 45 },
			["Shoe|shekzeer"] = { 10, 10, 50, 45 },
			["Mgrllmgrlrr|shekzeer"] = { 7, 8, 11, 46 },
			["Tail|razorfen"] = { 3, 2, 29, 101 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 10, 10, -60, 46 },
			["Dmforboost|garalon"] = { 10, 10, 60, 45 },
			["Shoe|shekzeer"] = { 10, 10, 50, 45 },
			["Mgrllmgrlrr|shekzeer"] = { 7, 8, 11, 46 },
			["Kream|shekzeer"] = { 4, 8, 21, 670 },
			["Thepríest|mirage-raceway"] = { 6, 2, 35, 689 },
			["Icantrap|shekzeer"] = { 1, 6, -5, 669 },
			["Тюбик|flamegor"] = { 1, 5, -22, 718 },
			["Biggestegoeu|shekzeer"] = { 4, 1, 4, 706 },
			["Tail|razorfen"] = { 3, 2, 29, 101 },
			["Пивнаяшлёндр|flamegor"] = { 1, 2, -4, 687 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Azn|shekzeer"] = { 10, 10, -60, 46 },
			["Dmforboost|garalon"] = { 10, 10, 60, 45 },
			["Shoe|shekzeer"] = { 10, 10, 50, 45 },
			["Icantrap|shekzeer"] = { 4, 11, 3, 669 },
			["Kream|shekzeer"] = { 4, 11, 0, 670 },
			["Mgrllmgrlrr|shekzeer"] = { 7, 8, 11, 46 },
			["Тюбик|flamegor"] = { 3, 8, -34, 718 },
			["Thepríest|mirage-raceway"] = { 6, 2, 35, 689 },
			["Biggestegoeu|shekzeer"] = { 5, 1, 5, 706 },
			["Орешкикпивку|flamegor"] = { 2, 4, -25, 750 },
			["Tail|razorfen"] = { 3, 2, 29, 101 },
			["Пивнаяшлёндр|flamegor"] = { 1, 4, -29, 687 },
		},
	},
}

