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
	built = 1798387220,
	builtText = "2026-12-27 11:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 1091 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 1084 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 1112 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 1006 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 1096 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 1129 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 1122 },
			["Commitment|shekzeer"] = { 0, 3, -18, 1061 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 1217 },
			["Mnm|shekzeer"] = { 0, 3, 0, 1144 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 1095 },
			["Alesant|shekzeer"] = { 0, 2, -22, 1251 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 1186 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 1112 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 1198 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 1186 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 1066 },
			["Røvklásker|garalon"] = { 0, 1, 0, 1075 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 1066 },
			["Zabir|everlook"] = { 1, 0, 6, 1244 },
		},
	},
}

