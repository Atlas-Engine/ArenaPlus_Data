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
	built = 1798286421,
	builtText = "2026-12-26 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 227 },
			["Shoe|shekzeer"] = { 12, 11, 68, 227 },
			["Azn|shekzeer"] = { 21, 0, 197, 238 },
			["Soup|garalon"] = { 0, 14, -106, 267 },
			["Tail|razorfen"] = { 0, 7, -49, 237 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 226 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 227 },
			["Shoe|shekzeer"] = { 12, 11, 68, 227 },
			["Azn|shekzeer"] = { 21, 0, 197, 238 },
			["Jaakùx|shekzeer"] = { 7, 8, 104, 637 },
			["Biggestegoeu|shekzeer"] = { 8, 6, -13, 589 },
			["Gavno|shekzeer"] = { 9, 5, -11, 633 },
			["Soup|garalon"] = { 0, 14, -106, 267 },
			["ßonnießlue|shekzeer"] = { 8, 6, -12, 635 },
			["Savexx|shekzeer"] = { 5, 7, -21, 590 },
			["Sofear|everlook"] = { 5, 5, 10, 659 },
			["Talbyfirst|shekzeer"] = { 4, 4, 6, 696 },
			["Tail|razorfen"] = { 0, 7, -49, 237 },
			["Тёмаубивай|flamegor"] = { 4, 3, 59, 719 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 593 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 636 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 226 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 226 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 590 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 589 },
			["Dmforboost|garalon"] = { 9, 14, 50, 227 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 637 },
			["Shoe|shekzeer"] = { 12, 11, 68, 227 },
			["Gavno|shekzeer"] = { 13, 9, -35, 633 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 635 },
			["Azn|shekzeer"] = { 21, 0, 197, 238 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 749 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 696 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 740 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 739 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 721 },
			["Soup|garalon"] = { 0, 14, -106, 267 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 719 },
			["Sofear|everlook"] = { 5, 7, -7, 659 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 925 },
			["Karnex|shekzeer"] = { 5, 2, 18, 766 },
			["Tail|razorfen"] = { 0, 7, -49, 237 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 593 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 636 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 226 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 226 },
		},
	},
}

