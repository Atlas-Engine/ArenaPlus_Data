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
	built = 1798318824,
	builtText = "2026-12-26 04:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ayleenah|mirage-raceway"] = { 2, 3, 30, 46 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 46 },
			["Ñqqa|shekzeer"] = { 2, 0, 23, 46 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 58 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 46 },
			["Jallakebab|shekzeer"] = { 1, 0, 4, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ayleenah|mirage-raceway"] = { 2, 3, 30, 46 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 78 },
			["Alesant|shekzeer"] = { 0, 2, -22, 111 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 46 },
			["Ñqqa|shekzeer"] = { 2, 0, 23, 46 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 58 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 46 },
			["Jallakebab|shekzeer"] = { 1, 0, 4, 46 },
			["Zabir|everlook"] = { 1, 0, 6, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ayleenah|mirage-raceway"] = { 2, 3, 30, 46 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 78 },
			["Alesant|shekzeer"] = { 0, 2, -22, 111 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 46 },
			["Ñqqa|shekzeer"] = { 2, 0, 23, 46 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 58 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 46 },
			["Jallakebab|shekzeer"] = { 1, 0, 4, 46 },
			["Zabir|everlook"] = { 1, 0, 6, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ayleenah|mirage-raceway"] = { 2, 3, 30, 46 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 78 },
			["Alesant|shekzeer"] = { 0, 2, -22, 111 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 46 },
			["Ñqqa|shekzeer"] = { 2, 0, 23, 46 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 58 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 46 },
			["Jallakebab|shekzeer"] = { 1, 0, 4, 46 },
			["Zabir|everlook"] = { 1, 0, 6, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 1129 },
			["Savexx|shekzeer"] = { 13, 14, 20, 1130 },
			["Dmforboost|garalon"] = { 9, 14, 50, 767 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 1177 },
			["Shoe|shekzeer"] = { 12, 11, 68, 767 },
			["Gavno|shekzeer"] = { 13, 9, -35, 1173 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 1175 },
			["Azn|shekzeer"] = { 21, 0, 197, 778 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 1289 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 1236 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 1280 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 1279 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1261 },
			["Soup|garalon"] = { 0, 14, -106, 807 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 1259 },
			["Sofear|everlook"] = { 5, 5, 10, 1199 },
			["Tail|razorfen"] = { 0, 7, -49, 777 },
			["Ayleenah|mirage-raceway"] = { 2, 3, 30, 46 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 1133 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 78 },
			["Alesant|shekzeer"] = { 0, 2, -22, 111 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 46 },
			["Karnex|shekzeer"] = { 0, 2, -19, 1306 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 1176 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 766 },
			["Ñqqa|shekzeer"] = { 2, 0, 23, 46 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 766 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 58 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 46 },
			["Jallakebab|shekzeer"] = { 1, 0, 4, 46 },
			["Zabir|everlook"] = { 1, 0, 6, 104 },
		},
	},
}

