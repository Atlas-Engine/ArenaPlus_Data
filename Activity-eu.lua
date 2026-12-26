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
	built = 1798290022,
	builtText = "2026-12-26 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 287 },
			["Shoe|shekzeer"] = { 12, 11, 68, 287 },
			["Azn|shekzeer"] = { 21, 0, 197, 298 },
			["Soup|garalon"] = { 0, 14, -106, 327 },
			["Tail|razorfen"] = { 0, 7, -49, 297 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 286 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 286 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 287 },
			["Shoe|shekzeer"] = { 12, 11, 68, 287 },
			["Azn|shekzeer"] = { 21, 0, 197, 298 },
			["Jaakùx|shekzeer"] = { 7, 8, 104, 697 },
			["Biggestegoeu|shekzeer"] = { 8, 6, -13, 649 },
			["Gavno|shekzeer"] = { 9, 5, -11, 693 },
			["Soup|garalon"] = { 0, 14, -106, 327 },
			["ßonnießlue|shekzeer"] = { 8, 6, -12, 695 },
			["Savexx|shekzeer"] = { 5, 7, -21, 650 },
			["Sofear|everlook"] = { 5, 5, 10, 719 },
			["Tail|razorfen"] = { 0, 7, -49, 297 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 653 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 696 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 286 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 286 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 650 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 649 },
			["Dmforboost|garalon"] = { 9, 14, 50, 287 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 697 },
			["Shoe|shekzeer"] = { 12, 11, 68, 287 },
			["Gavno|shekzeer"] = { 13, 9, -35, 693 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 695 },
			["Azn|shekzeer"] = { 21, 0, 197, 298 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 809 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 756 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 800 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 799 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 781 },
			["Soup|garalon"] = { 0, 14, -106, 327 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 779 },
			["Sofear|everlook"] = { 5, 7, -7, 719 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 985 },
			["Karnex|shekzeer"] = { 5, 2, 18, 826 },
			["Tail|razorfen"] = { 0, 7, -49, 297 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 653 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 696 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 286 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 286 },
		},
	},
}

