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
	built = 1796864315,
	builtText = "2026-12-09 07:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 5, 4, -44, 53 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 4 },
			["Willinek|nightslayer"] = { 0, 5, -28, 24 },
			["Prettysnéaky|dreamscythe"] = { 0, 2, -15, 23 },
			["Swackedx|dreamscythe"] = { 0, 1, -15, 20 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 4, -35, 53 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 23 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 4 },
			["Willinek|nightslayer"] = { 0, 5, -28, 24 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 171 },
			["Creationw|nightslayer"] = { 0, 1, -21, 171 },
			["Swackedx|dreamscythe"] = { 0, 1, -15, 20 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 4, -35, 53 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 23 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 4 },
			["Willinek|nightslayer"] = { 0, 5, -28, 24 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 171 },
			["Creationw|nightslayer"] = { 0, 1, -21, 171 },
			["Swackedx|dreamscythe"] = { 0, 1, -15, 20 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 4, -35, 53 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 23 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 4 },
			["Willinek|nightslayer"] = { 0, 5, -28, 24 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 171 },
			["Creationw|nightslayer"] = { 0, 1, -21, 171 },
			["Swackedx|dreamscythe"] = { 0, 1, -15, 20 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 8, 4, -35, 53 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 23 },
			["Cutelilgirl|dreamscythe"] = { 8, 2, 10, 4 },
			["Duudah|nightslayer"] = { 4, 6, -38, 1138 },
			["Gzlol|dreamscythe"] = { 7, 1, 19, 1431 },
			["Varedis|dreamscythe"] = { 7, 0, 25, 1431 },
			["Swackedx|dreamscythe"] = { 5, 1, -15, 20 },
			["Willinek|nightslayer"] = { 0, 5, -28, 24 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 171 },
			["Creationw|nightslayer"] = { 0, 1, -21, 171 },
			["Morepower|nightslayer"] = { 1, 0, 8, 1431 },
			["Notwzbx|dreamscythe"] = { 0, 1, -6, 1431 },
			["Yodead|nightslayer"] = { 1, 0, 5, 1431 },
		},
	},
}

