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
	built = 1798293632,
	builtText = "2026-12-26 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 347 },
			["Shoe|shekzeer"] = { 12, 11, 68, 347 },
			["Azn|shekzeer"] = { 21, 0, 197, 358 },
			["Tail|razorfen"] = { 0, 7, -49, 357 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 347 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 347 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 347 },
			["Shoe|shekzeer"] = { 12, 11, 68, 347 },
			["Azn|shekzeer"] = { 21, 0, 197, 358 },
			["Biggestegoeu|shekzeer"] = { 8, 6, -13, 710 },
			["Soup|garalon"] = { 0, 14, -106, 387 },
			["Savexx|shekzeer"] = { 5, 7, -21, 710 },
			["Tail|razorfen"] = { 0, 7, -49, 357 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 714 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 347 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 347 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 710 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 710 },
			["Dmforboost|garalon"] = { 9, 14, 50, 347 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 757 },
			["Shoe|shekzeer"] = { 12, 11, 68, 347 },
			["Gavno|shekzeer"] = { 13, 9, -35, 753 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 755 },
			["Azn|shekzeer"] = { 21, 0, 197, 358 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 869 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 816 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 860 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 859 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 841 },
			["Soup|garalon"] = { 0, 14, -106, 387 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 839 },
			["Sofear|everlook"] = { 5, 7, -7, 779 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 1045 },
			["Karnex|shekzeer"] = { 5, 2, 18, 887 },
			["Tail|razorfen"] = { 0, 7, -49, 357 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 714 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 756 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 347 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 347 },
		},
	},
}

