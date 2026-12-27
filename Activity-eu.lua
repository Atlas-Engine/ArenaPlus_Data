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
	built = 1798336825,
	builtText = "2026-12-26 09:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ayleenah|mirage-raceway"] = { 0, 1, -6, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 251 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 244 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 272 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 166 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 256 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 289 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 282 },
			["Commitment|shekzeer"] = { 0, 3, -18, 221 },
			["Mnm|shekzeer"] = { 0, 3, 0, 304 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 255 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 346 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 272 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 358 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 346 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 226 },
			["Røvklásker|garalon"] = { 0, 1, 0, 235 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 226 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 251 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 244 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 272 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 166 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 256 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 289 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 282 },
			["Commitment|shekzeer"] = { 0, 3, -18, 221 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 378 },
			["Mnm|shekzeer"] = { 0, 3, 0, 304 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 255 },
			["Alesant|shekzeer"] = { 0, 2, -22, 411 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 346 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 272 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 358 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 346 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 226 },
			["Røvklásker|garalon"] = { 0, 1, 0, 235 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 226 },
			["Zabir|everlook"] = { 1, 0, 6, 404 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 1067 },
			["Shoe|shekzeer"] = { 12, 11, 68, 1067 },
			["Azn|shekzeer"] = { 21, 0, 197, 1078 },
			["Biggestegoeu|shekzeer"] = { 8, 6, -13, 1429 },
			["Soup|garalon"] = { 0, 14, -106, 1107 },
			["Jallakebab|shekzeer"] = { 11, 1, 52, 251 },
			["Savexx|shekzeer"] = { 5, 7, -21, 1430 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 244 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 272 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 166 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 256 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 289 },
			["Tail|razorfen"] = { 0, 7, -49, 1077 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 282 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 1433 },
			["Commitment|shekzeer"] = { 0, 3, -18, 221 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 378 },
			["Mnm|shekzeer"] = { 0, 3, 0, 304 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 255 },
			["Alesant|shekzeer"] = { 0, 2, -22, 411 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 346 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 1066 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 1066 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 272 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 358 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 346 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 226 },
			["Røvklásker|garalon"] = { 0, 1, 0, 235 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 226 },
			["Zabir|everlook"] = { 1, 0, 6, 404 },
		},
	},
}

