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
	built = 1798358423,
	builtText = "2026-12-27 03:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Jallakebab|shekzeer"] = { 11, 1, 52, 611 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 604 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 632 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 526 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 616 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 649 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 642 },
			["Commitment|shekzeer"] = { 0, 3, -18, 581 },
			["Mnm|shekzeer"] = { 0, 3, 0, 664 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 615 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 706 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 632 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 718 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 706 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 586 },
			["Røvklásker|garalon"] = { 0, 1, 0, 595 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 586 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Dmforboost|garalon"] = { 9, 14, 50, 1427 },
			["Shoe|shekzeer"] = { 12, 11, 68, 1427 },
			["Azn|shekzeer"] = { 21, 0, 197, 1438 },
			["Jallakebab|shekzeer"] = { 11, 1, 52, 611 },
			["Smashbangz|shekzeer"] = { 10, 1, 63, 604 },
			["Straviouse|hoptallus"] = { 3, 6, 21, 632 },
			["Ayleenah|mirage-raceway"] = { 2, 5, 22, 526 },
			["Ñqqa|shekzeer"] = { 6, 1, 82, 616 },
			["Shockpowé|shekzeer"] = { 3, 4, 23, 649 },
			["Tail|razorfen"] = { 0, 7, -49, 1437 },
			["Numanuxna|shekzeer"] = { 2, 3, -38, 642 },
			["Commitment|shekzeer"] = { 0, 3, -18, 581 },
			["Injurieux|shekzeer"] = { 1, 2, 6, 738 },
			["Mnm|shekzeer"] = { 0, 3, 0, 664 },
			["Shizophrenia|everlook"] = { 0, 3, -18, 615 },
			["Alesant|shekzeer"] = { 0, 2, -22, 771 },
			["Bikethiefx|shekzeer"] = { 2, 0, 33, 706 },
			["Mgrllmgrlrr|shekzeer"] = { 2, 0, 28, 1426 },
			["Schaefchen|shekzeer"] = { 2, 0, 15, 1426 },
			["Stopsheep|shekzeer"] = { 0, 2, -8, 632 },
			["Xdkale|shekzeer"] = { 0, 2, 0, 718 },
			["Exotiques|shekzeer"] = { 1, 0, 11, 706 },
			["Qopsz|shekzeer"] = { 1, 0, 15, 586 },
			["Røvklásker|garalon"] = { 0, 1, 0, 595 },
			["Yrsk|shekzeer"] = { 1, 0, 14, 586 },
			["Zabir|everlook"] = { 1, 0, 6, 764 },
		},
	},
}

