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
	built = 1798275625,
	builtText = "2026-12-26 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 47 },
			["Shoe|shekzeer"] = { 12, 11, 68, 47 },
			["Azn|shekzeer"] = { 21, 0, 197, 58 },
			["Tail|razorfen"] = { 0, 7, -49, 57 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 46 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 47 },
			["Shoe|shekzeer"] = { 12, 11, 68, 47 },
			["Azn|shekzeer"] = { 21, 0, 197, 58 },
			["Soup|garalon"] = { 0, 14, -106, 87 },
			["Tail|razorfen"] = { 0, 7, -49, 57 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 46 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 47 },
			["Shoe|shekzeer"] = { 12, 11, 68, 47 },
			["Azn|shekzeer"] = { 21, 0, 197, 58 },
			["Soup|garalon"] = { 0, 14, -106, 87 },
			["Tail|razorfen"] = { 0, 7, -49, 57 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 46 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 409 },
			["Savexx|shekzeer"] = { 13, 14, 20, 410 },
			["Dmforboost|garalon"] = { 9, 14, 50, 47 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 457 },
			["Shoe|shekzeer"] = { 12, 11, 68, 47 },
			["Gavno|shekzeer"] = { 13, 9, -35, 453 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 455 },
			["Azn|shekzeer"] = { 21, 0, 197, 58 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 569 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 516 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 560 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 559 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 541 },
			["Soup|garalon"] = { 0, 14, -106, 87 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 539 },
			["Sofear|everlook"] = { 5, 5, 10, 479 },
			["Tail|razorfen"] = { 0, 7, -49, 57 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 413 },
			["Karnex|shekzeer"] = { 0, 2, -19, 586 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 456 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 46 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 32, 193, 47 },
			["Shoe|shekzeer"] = { 25, 29, 211, 47 },
			["Azn|shekzeer"] = { 36, 13, 390, 58 },
			["Tail|razorfen"] = { 17, 20, 167, 57 },
			["Savexx|shekzeer"] = { 13, 19, -22, 410 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 409 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 457 },
			["Gavno|shekzeer"] = { 13, 9, -35, 453 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 455 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 569 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 516 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 560 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 559 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 541 },
			["Soup|garalon"] = { 0, 14, -106, 87 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 539 },
			["Sofear|everlook"] = { 5, 7, -7, 479 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 745 },
			["Karnex|shekzeer"] = { 5, 2, 18, 586 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 413 },
			["Schaefchen|shekzeer"] = { 4, 0, 25, 46 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 456 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 46 },
		},
	},
}

