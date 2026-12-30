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
	built = 1798621221,
	builtText = "2026-12-30 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Tail|razorfen"] = { 3, 2, 29, 41 },
			["Azn|shekzeer"] = { 2, 2, -15, 45 },
			["Dmforboost|garalon"] = { 2, 2, 15, 45 },
			["Shoe|shekzeer"] = { 2, 2, 13, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Tail|razorfen"] = { 3, 2, 29, 41 },
			["Azn|shekzeer"] = { 2, 2, -15, 45 },
			["Dmforboost|garalon"] = { 2, 2, 15, 45 },
			["Shoe|shekzeer"] = { 2, 2, 13, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Tail|razorfen"] = { 3, 2, 29, 41 },
			["Azn|shekzeer"] = { 2, 2, -15, 45 },
			["Dmforboost|garalon"] = { 2, 2, 15, 45 },
			["Shoe|shekzeer"] = { 2, 2, 13, 45 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Icantrap|shekzeer"] = { 4, 11, 3, 609 },
			["Kream|shekzeer"] = { 4, 11, 0, 610 },
			["Тюбик|flamegor"] = { 3, 8, -34, 658 },
			["Thepríest|mirage-raceway"] = { 6, 2, 35, 629 },
			["Biggestegoeu|shekzeer"] = { 5, 1, 5, 646 },
			["Орешкикпивку|flamegor"] = { 2, 4, -25, 690 },
			["Tail|razorfen"] = { 3, 2, 29, 41 },
			["Azn|shekzeer"] = { 2, 2, -15, 45 },
			["Dmforboost|garalon"] = { 2, 2, 15, 45 },
			["Shoe|shekzeer"] = { 2, 2, 13, 45 },
			["Пивнаяшлёндр|flamegor"] = { 1, 2, -4, 627 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Icantrap|shekzeer"] = { 4, 11, 3, 609 },
			["Kream|shekzeer"] = { 4, 11, 0, 610 },
			["Тюбик|flamegor"] = { 3, 8, -34, 658 },
			["Thepríest|mirage-raceway"] = { 6, 2, 35, 629 },
			["Biggestegoeu|shekzeer"] = { 5, 1, 5, 646 },
			["Орешкикпивку|flamegor"] = { 2, 4, -25, 690 },
			["Tail|razorfen"] = { 3, 2, 29, 41 },
			["Пивнаяшлёндр|flamegor"] = { 1, 4, -29, 627 },
			["Azn|shekzeer"] = { 2, 2, -15, 45 },
			["Dmforboost|garalon"] = { 2, 2, 15, 45 },
			["Shoe|shekzeer"] = { 2, 2, 13, 45 },
		},
	},
}

