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
	built = 1798326025,
	builtText = "2026-12-26 06:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Commitment|shekzeer"] = { 0, 3, -18, 41 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 46 },
			["Røvklásker|garalon"] = { 0, 1, 0, 55 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 71 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 64 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 92 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 76 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 109 },
			["Ayleenah|mirage-raceway"] = { 2, 4, 28, 92 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 102 },
			["Commitment|shekzeer"] = { 0, 3, -18, 41 },
			["Mnm|shekzeer"] = { 0, 3, 0, 124 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 75 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 166 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 92 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 178 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 166 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 46 },
			["Røvklásker|garalon"] = { 0, 1, 0, 55 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 71 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 64 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 92 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 76 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 109 },
			["Ayleenah|mirage-raceway"] = { 2, 4, 28, 92 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 102 },
			["Commitment|shekzeer"] = { 0, 3, -18, 41 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 198 },
			["Mnm|shekzeer"] = { 0, 3, 0, 124 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 75 },
			["Alesant|shekzeer"] = { 0, 2, -22, 231 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 166 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 92 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 178 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 166 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 46 },
			["Røvklásker|garalon"] = { 0, 1, 0, 55 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 46 },
			["Zabir|everlook"] = { 1, 0, 6, 224 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 71 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 64 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 92 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 76 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 109 },
			["Ayleenah|mirage-raceway"] = { 2, 4, 28, 92 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 102 },
			["Commitment|shekzeer"] = { 0, 3, -18, 41 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 198 },
			["Mnm|shekzeer"] = { 0, 3, 0, 124 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 75 },
			["Alesant|shekzeer"] = { 0, 2, -22, 231 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 166 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 92 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 178 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 166 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 46 },
			["Røvklásker|garalon"] = { 0, 1, 0, 55 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 46 },
			["Zabir|everlook"] = { 1, 0, 6, 224 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 21, 10, 14, 1249 },
			["Savexx|shekzeer"] = { 13, 14, 20, 1250 },
			["Dmforboost|garalon"] = { 9, 14, 50, 887 },
			["Jaakùx|shekzeer"] = { 11, 12, 174, 1297 },
			["Shoe|shekzeer"] = { 12, 11, 68, 887 },
			["Gavno|shekzeer"] = { 13, 9, -35, 1293 },
			["Azn|shekzeer"] = { 21, 0, 197, 898 },
			["ßonnießlue|shekzeer"] = { 11, 9, -26, 1295 },
			["Bubblebêé|everlook"] = { 8, 9, 68, 1409 },
			["Talbyfirst|shekzeer"] = { 8, 9, -7, 1356 },
			["Blyatmanx|shekzeer"] = { 4, 11, -45, 1400 },
			["Doublebust|shekzeer"] = { 4, 11, -51, 1399 },
			["Dreamfox|shekzeer"] = { 6, 8, 20, 1381 },
			["Soup|garalon"] = { 0, 14, -106, 927 },
			["Тёмаубивай|flamegor"] = { 6, 8, 79, 1379 },
			["Jallakebab|shekzeer"] = { 11, 1, 52, 71 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 64 },
			["Sofear|everlook"] = { 5, 5, 10, 1319 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 92 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 76 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 109 },
			["Tail|razorfen"] = { 0, 7, -49, 897 },
			["Ayleenah|mirage-raceway"] = { 2, 4, 28, 92 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 102 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 1253 },
			["Commitment|shekzeer"] = { 0, 3, -18, 41 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 198 },
			["Mnm|shekzeer"] = { 0, 3, 0, 124 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 75 },
			["Alesant|shekzeer"] = { 0, 2, -22, 231 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 166 },
			["Karnex|shekzeer"] = { 0, 2, -19, 1426 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 1296 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 886 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 886 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 92 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 178 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 166 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 46 },
			["Røvklásker|garalon"] = { 0, 1, 0, 55 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 46 },
			["Zabir|everlook"] = { 1, 0, 6, 224 },
		},
	},
}

