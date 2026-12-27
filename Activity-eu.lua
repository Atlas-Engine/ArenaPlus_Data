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
	built = 1798333223,
	builtText = "2026-12-26 08:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Commitment|shekzeer"] = { 0, 3, -18, 161 },
			["Ayleenah|mirage-raceway"] = { 0, 1, -6, 106 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 166 },
			["Røvklásker|garalon"] = { 0, 1, 0, 175 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 166 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 191 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 184 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 212 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 106 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 196 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 229 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 222 },
			["Commitment|shekzeer"] = { 0, 3, -18, 161 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 318 },
			["Mnm|shekzeer"] = { 0, 3, 0, 244 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 195 },
			["Alesant|shekzeer"] = { 0, 2, -22, 351 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 286 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 212 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 298 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 286 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 166 },
			["Røvklásker|garalon"] = { 0, 1, 0, 175 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 166 },
			["Zabir|everlook"] = { 1, 0, 6, 344 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 191 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 184 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 212 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 106 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 196 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 229 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 222 },
			["Commitment|shekzeer"] = { 0, 3, -18, 161 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 318 },
			["Mnm|shekzeer"] = { 0, 3, 0, 244 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 195 },
			["Alesant|shekzeer"] = { 0, 2, -22, 351 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 286 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 212 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 298 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 286 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 166 },
			["Røvklásker|garalon"] = { 0, 1, 0, 175 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 166 },
			["Zabir|everlook"] = { 1, 0, 6, 344 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 1007 },
			["Shoe|shekzeer"] = { 12, 11, 68, 1007 },
			["Azn|shekzeer"] = { 21, 0, 197, 1018 },
			["Jaakùx|shekzeer"] = { 7, 8, 104, 1417 },
			["Biggestegoeu|shekzeer"] = { 8, 6, -13, 1369 },
			["Gavno|shekzeer"] = { 9, 5, -11, 1413 },
			["Soup|garalon"] = { 0, 14, -106, 1047 },
			["ßonnießlue|shekzeer"] = { 8, 6, -12, 1415 },
			["Jallakebab|shekzeer"] = { 11, 1, 52, 191 },
			["Savexx|shekzeer"] = { 5, 7, -21, 1370 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 184 },
			["Sofear|everlook"] = { 5, 5, 10, 1439 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 212 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 106 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 196 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 229 },
			["Tail|razorfen"] = { 0, 7, -49, 1017 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 222 },
			["Ròèls|shekzeer"] = { 2, 3, -1, 1373 },
			["Commitment|shekzeer"] = { 0, 3, -18, 161 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 318 },
			["Mnm|shekzeer"] = { 0, 3, 0, 244 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 195 },
			["Alesant|shekzeer"] = { 0, 2, -22, 351 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 286 },
			["Kenblöck|mirage-raceway"] = { 0, 2, 0, 1416 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 1006 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 1006 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 212 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 298 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 286 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 166 },
			["Røvklásker|garalon"] = { 0, 1, 0, 175 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 166 },
			["Zabir|everlook"] = { 1, 0, 6, 344 },
		},
	},
}

