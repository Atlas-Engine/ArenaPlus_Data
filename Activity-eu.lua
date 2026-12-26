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
	built = 1798282823,
	builtText = "2026-12-26 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 167 },
			["Shoe|shekzeer"] = { 12, 11, 68, 167 },
			["Azn|shekzeer"] = { 21, 0, 197, 178 },
			["Tail|razorfen"] = { 0, 7, -49, 177 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 166 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 167 },
			["Shoe|shekzeer"] = { 12, 11, 68, 167 },
			["Azn|shekzeer"] = { 21, 0, 197, 178 },
			["Soup|garalon"] = { 0, 14, -106, 207 },
			["Tail|razorfen"] = { 0, 7, -49, 177 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 166 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 529 },
			["Savexx|shekzeer"] = { 13, 14, 20, 530 },
			["Dmforboost|garalon"] = { 9, 14, 50, 167 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 577 },
			["Shoe|shekzeer"] = { 12, 11, 68, 167 },
			["Gavno|shekzeer"] = { 13, 9, -35, 573 },
			["Azn|shekzeer"] = { 21, 0, 197, 178 },
			["ßonnießlue|shekzeer"] = { 11, 9, -26, 575 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 689 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 636 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 680 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 679 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 661 },
			["Soup|garalon"] = { 0, 14, -106, 207 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 659 },
			["Sofear|everlook"] = { 5, 5, 10, 599 },
			["Tail|razorfen"] = { 0, 7, -49, 177 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 533 },
			["Karnex|shekzeer"] = { 0, 2, -19, 706 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 576 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 166 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 530 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 529 },
			["Dmforboost|garalon"] = { 9, 14, 50, 167 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 577 },
			["Shoe|shekzeer"] = { 12, 11, 68, 167 },
			["Gavno|shekzeer"] = { 13, 9, -35, 573 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 575 },
			["Azn|shekzeer"] = { 21, 0, 197, 178 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 689 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 636 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 680 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 679 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 661 },
			["Soup|garalon"] = { 0, 14, -106, 207 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 659 },
			["Sofear|everlook"] = { 5, 7, -7, 599 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 865 },
			["Karnex|shekzeer"] = { 5, 2, 18, 706 },
			["Tail|razorfen"] = { 0, 7, -49, 177 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 533 },
			["Schaefchen|shekzeer"] = { 4, 0, 25, 166 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 576 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 166 },
		},
	},
}

