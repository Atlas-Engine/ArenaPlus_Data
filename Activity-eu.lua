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
	built = 1798304423,
	builtText = "2026-12-26 12:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 527 },
			["Shoe|shekzeer"] = { 12, 11, 68, 527 },
			["Azn|shekzeer"] = { 21, 0, 197, 538 },
			["Soup|garalon"] = { 0, 14, -106, 567 },
			["Tail|razorfen"] = { 0, 7, -49, 537 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 526 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 526 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 13, 19, -22, 890 },
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 889 },
			["Dmforboost|garalon"] = { 9, 14, 50, 527 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 937 },
			["Shoe|shekzeer"] = { 12, 11, 68, 527 },
			["Gavno|shekzeer"] = { 13, 9, -35, 933 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 935 },
			["Azn|shekzeer"] = { 21, 0, 197, 538 },
			["Bubblebêé|everlook"] = { 8, 12, 56, 1049 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 996 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 1040 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 1039 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1021 },
			["Soup|garalon"] = { 0, 14, -106, 567 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 1019 },
			["Sofear|everlook"] = { 5, 7, -7, 959 },
			["Derxibro|shekzeer"] = { 5, 2, 13, 1225 },
			["Karnex|shekzeer"] = { 5, 2, 18, 1066 },
			["Tail|razorfen"] = { 0, 7, -49, 537 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 893 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 936 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 526 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 526 },
		},
	},
}

