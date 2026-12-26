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
	built = 1798308019,
	builtText = "2026-12-26 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 587 },
			["Shoe|shekzeer"] = { 12, 11, 68, 587 },
			["Azn|shekzeer"] = { 21, 0, 197, 598 },
			["Soup|garalon"] = { 0, 14, -106, 627 },
			["Tail|razorfen"] = { 0, 7, -49, 597 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 586 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 950 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 949 },
			["Dmforboost|garalon"] = { 9, 14, 50, 587 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 997 },
			["Shoe|shekzeer"] = { 12, 11, 68, 587 },
			["Gavno|shekzeer"] = { 13, 9, -35, 993 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 995 },
			["Azn|shekzeer"] = { 21, 0, 197, 598 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 1109 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 1056 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 1100 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 1099 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1081 },
			["Soup|garalon"] = { 0, 14, -106, 627 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 1079 },
			["Sofear|everlook"] = { 5, 7, -7, 1019 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 1285 },
			["Karnex|shekzeer"] = { 5, 2, 18, 1126 },
			["Tail|razorfen"] = { 0, 7, -49, 597 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 953 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 996 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 586 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 586 },
		},
	},
}

