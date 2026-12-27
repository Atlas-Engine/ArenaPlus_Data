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
	built = 1798329627,
	builtText = "2026-12-26 07:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ayleenah|mirage-raceway"] = { 0, 1, -6, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 10, 1, 48, 131 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 124 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 152 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 169 },
			["Ñqqa|shekzeer"] = { 4, 1, 59, 136 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 162 },
			["Commitment|shekzeer"] = { 0, 3, -18, 101 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 135 },
			["Ayleenah|mirage-raceway"] = { 0, 2, -8, 46 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 152 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 106 },
			["Røvklásker|garalon"] = { 0, 1, 0, 115 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 106 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 131 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 124 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 152 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 46 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 136 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 169 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 162 },
			["Commitment|shekzeer"] = { 0, 3, -18, 101 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 258 },
			["Mnm|shekzeer"] = { 0, 3, 0, 184 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 135 },
			["Alesant|shekzeer"] = { 0, 2, -22, 291 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 226 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 152 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 238 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 226 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 106 },
			["Røvklásker|garalon"] = { 0, 1, 0, 115 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 106 },
			["Zabir|everlook"] = { 1, 0, 6, 284 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 131 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 124 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 152 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 46 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 136 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 169 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 162 },
			["Commitment|shekzeer"] = { 0, 3, -18, 101 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 258 },
			["Mnm|shekzeer"] = { 0, 3, 0, 184 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 135 },
			["Alesant|shekzeer"] = { 0, 2, -22, 291 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 226 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 152 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 238 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 226 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 106 },
			["Røvklásker|garalon"] = { 0, 1, 0, 115 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 106 },
			["Zabir|everlook"] = { 1, 0, 6, 284 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 947 },
			["Shoe|shekzeer"] = { 12, 11, 68, 947 },
			["Azn|shekzeer"] = { 21, 0, 197, 958 },
			["Jaakùx|shekzeer"] = { 7, 8, 104, 1357 },
			["Biggestegoeu|shekzeer"] = { 8, 6, -13, 1309 },
			["Gavno|shekzeer"] = { 9, 5, -11, 1353 },
			["Soup|garalon"] = { 0, 14, -106, 987 },
			["ßonnießlue|shekzeer"] = { 8, 6, -12, 1355 },
			["Jallakebab|shekzeer"] = { 11, 1, 52, 131 },
			["Savexx|shekzeer"] = { 5, 7, -21, 1310 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 124 },
			["Sofear|everlook"] = { 5, 5, 10, 1379 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 152 },
			["Talbyfirst|shekzeer"] = { 4, 4, 6, 1416 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 46 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 136 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 169 },
			["Tail|razorfen"] = { 0, 7, -49, 957 },
			["Тёмаубивай|flamegor"] = { 4, 3, 59, 1439 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 162 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 1313 },
			["Commitment|shekzeer"] = { 0, 3, -18, 101 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 258 },
			["Mnm|shekzeer"] = { 0, 3, 0, 184 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 135 },
			["Alesant|shekzeer"] = { 0, 2, -22, 291 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 226 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 1356 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 946 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 946 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 152 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 238 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 226 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 106 },
			["Røvklásker|garalon"] = { 0, 1, 0, 115 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 106 },
			["Zabir|everlook"] = { 1, 0, 6, 284 },
		},
	},
}

