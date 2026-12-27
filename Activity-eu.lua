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
	built = 1798380037,
	builtText = "2026-12-27 09:00 AM",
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
			["Jallakebab|shekzeer"] = { 11, 1, 52, 971 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 964 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 992 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 887 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 977 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 1009 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 1002 },
			["Commitment|shekzeer"] = { 0, 3, -18, 942 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 1098 },
			["Mnm|shekzeer"] = { 0, 3, 0, 1025 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 976 },
			["Alesant|shekzeer"] = { 0, 2, -22, 1132 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 1067 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 992 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 1078 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 1067 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 946 },
			["Røvklásker|garalon"] = { 0, 1, 0, 955 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 946 },
			["Zabir|everlook"] = { 1, 0, 6, 1124 },
		},
	},
}

