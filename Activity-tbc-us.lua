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
	built = 1797278313,
	builtText = "2026-12-14 02:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Quirkydomes|dreamscythe"] = { 1, 2, 4, 698 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 20, -18, 771 },
			["Quirkydomes|dreamscythe"] = { 13, 20, -60, 698 },
			["Ryanin|dreamscythe"] = { 19, 10, 20, 737 },
			["Gzlol|dreamscythe"] = { 15, 8, 27, 951 },
			["Dillytree|dreamscythe"] = { 8, 5, 15, 1009 },
			["Notwzbx|dreamscythe"] = { 8, 5, 8, 951 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 957 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 951 },
			["Willinek|nightslayer"] = { 7, 3, 33, 1131 },
			["Spicyarmpits|dreamscythe"] = { 6, 3, 8, 1142 },
			["Wzbx|dreamscythe"] = { 6, 3, 40, 1131 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 945 },
			["Triylz|nightslayer"] = { 2, 1, -18, 771 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 771 },
		},
	},
}

