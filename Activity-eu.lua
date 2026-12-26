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
	built = 1798279222,
	builtText = "2026-12-26 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 107 },
			["Shoe|shekzeer"] = { 12, 11, 68, 107 },
			["Azn|shekzeer"] = { 21, 0, 197, 118 },
			["Soup|garalon"] = { 0, 14, -106, 147 },
			["Tail|razorfen"] = { 0, 7, -49, 117 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 106 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 107 },
			["Shoe|shekzeer"] = { 12, 11, 68, 107 },
			["Azn|shekzeer"] = { 21, 0, 197, 118 },
			["Soup|garalon"] = { 0, 14, -106, 147 },
			["Tail|razorfen"] = { 0, 7, -49, 117 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 106 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 469 },
			["Savexx|shekzeer"] = { 13, 14, 20, 470 },
			["Dmforboost|garalon"] = { 9, 14, 50, 107 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 517 },
			["Shoe|shekzeer"] = { 12, 11, 68, 107 },
			["Gavno|shekzeer"] = { 13, 9, -35, 513 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 515 },
			["Azn|shekzeer"] = { 21, 0, 197, 118 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 629 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 576 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 620 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 619 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 601 },
			["Soup|garalon"] = { 0, 14, -106, 147 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 599 },
			["Sofear|everlook"] = { 5, 5, 10, 539 },
			["Tail|razorfen"] = { 0, 7, -49, 117 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 473 },
			["Karnex|shekzeer"] = { 0, 2, -19, 646 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 516 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 106 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 22, 32, 193, 107 },
			["Shoe|shekzeer"] = { 25, 29, 211, 107 },
			["Tail|razorfen"] = { 17, 20, 167, 117 },
			["Savexx|shekzeer"] = { 13, 19, -22, 470 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 469 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 517 },
			["Gavno|shekzeer"] = { 13, 9, -35, 513 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 515 },
			["Azn|shekzeer"] = { 21, 0, 197, 118 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 629 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 576 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 620 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 619 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 601 },
			["Soup|garalon"] = { 0, 14, -106, 147 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 599 },
			["Sofear|everlook"] = { 5, 7, -7, 539 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 805 },
			["Karnex|shekzeer"] = { 5, 2, 18, 646 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 473 },
			["Schaefchen|shekzeer"] = { 4, 0, 25, 106 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 516 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 106 },
		},
	},
}

