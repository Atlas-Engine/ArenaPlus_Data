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

ns.ACTIVITY_BY_REGION["tbc-us"] = {
	built = 1797271112,
	builtText = "2026-12-14 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Quirkydomes|dreamscythe"] = { 2, 4, 6, 578 },
			["Ryanin|dreamscythe"] = { 4, 2, -5, 617 },
			["Grazmelkan|dreamscythe"] = { 1, 2, -3, 651 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 651 },
			["Triylz|nightslayer"] = { 0, 1, -22, 651 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 20, -18, 651 },
			["Quirkydomes|dreamscythe"] = { 13, 20, -60, 578 },
			["Ryanin|dreamscythe"] = { 19, 10, 20, 617 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 831 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 889 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 831 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 837 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 831 },
			["Willinek|nightslayer"] = { 7, 3, 33, 1011 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 1022 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 1011 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 825 },
			["Triylz|nightslayer"] = { 2, 1, -18, 651 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 651 },
		},
	},
}

