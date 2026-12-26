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
	built = 1798322428,
	builtText = "2026-12-26 05:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 10, 1, 48, 11 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 4 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 32 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 49 },
			["Ñqqa|shekzeer"] = { 4, 1, 59, 16 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 42 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 16 },
			["Ayleenah|mirage-raceway"] = { 0, 1, -2, 33 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 11 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 4 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 32 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 16 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 49 },
			["Ayleenah|mirage-raceway"] = { 2, 4, 28, 33 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 42 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 138 },
			["Mnm|shekzeer"] = { 0, 3, 0, 64 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 16 },
			["Alesant|shekzeer"] = { 0, 2, -22, 172 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 106 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 118 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 106 },
			["Zabir|everlook"] = { 1, 0, 6, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 11 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 4 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 32 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 16 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 49 },
			["Ayleenah|mirage-raceway"] = { 2, 4, 28, 33 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 42 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 138 },
			["Mnm|shekzeer"] = { 0, 3, 0, 64 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 16 },
			["Alesant|shekzeer"] = { 0, 2, -22, 172 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 106 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 118 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 106 },
			["Zabir|everlook"] = { 1, 0, 6, 164 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 11 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 4 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 32 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 16 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 49 },
			["Ayleenah|mirage-raceway"] = { 2, 4, 28, 33 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 42 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 138 },
			["Mnm|shekzeer"] = { 0, 3, 0, 64 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 16 },
			["Alesant|shekzeer"] = { 0, 2, -22, 172 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 106 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 118 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 106 },
			["Zabir|everlook"] = { 1, 0, 6, 164 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 1190 },
			["Savexx|shekzeer"] = { 13, 14, 20, 1190 },
			["Dmforboost|garalon"] = { 9, 14, 50, 827 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 1237 },
			["Shoe|shekzeer"] = { 12, 11, 68, 827 },
			["Gavno|shekzeer"] = { 13, 9, -35, 1233 },
			["ßonnießlue|shekzeer"] = { 12, 10, -37, 1235 },
			["Azn|shekzeer"] = { 21, 0, 197, 838 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 1349 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 1296 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 1340 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 1339 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1321 },
			["Soup|garalon"] = { 0, 14, -106, 867 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 1319 },
			["Jallakebab|shekzeer"] = { 11, 1, 52, 11 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 4 },
			["Sofear|everlook"] = { 5, 5, 10, 1259 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 32 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 16 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 49 },
			["Tail|razorfen"] = { 0, 7, -49, 837 },
			["Ayleenah|mirage-raceway"] = { 2, 4, 28, 33 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 42 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 1193 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 138 },
			["Mnm|shekzeer"] = { 0, 3, 0, 64 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 16 },
			["Alesant|shekzeer"] = { 0, 2, -22, 172 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 106 },
			["Karnex|shekzeer"] = { 0, 2, -19, 1366 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 1236 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 826 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 826 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 118 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 106 },
			["Zabir|everlook"] = { 1, 0, 6, 164 },
		},
	},
}

