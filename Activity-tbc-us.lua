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
	built = 1796875116,
	builtText = "2026-12-09 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cream|nightslayer"] = { 5, 0, 9, 35 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 35 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 13, -21, 171 },
			["Couchman|dreamscythe"] = { 9, 12, 41, 171 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 171 },
			["Tycat|nightslayer"] = { 15, 4, 10, 171 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 76 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 108 },
			["Swackedx|dreamscythe"] = { 6, 1, -5, 151 },
			["Yodead|nightslayer"] = { 2, 5, -25, 64 },
			["Cream|nightslayer"] = { 5, 0, 9, 35 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 35 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 110 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 141 },
			["Ryanin|dreamscythe"] = { 0, 1, -7, 138 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 13, -21, 171 },
			["Couchman|dreamscythe"] = { 9, 12, 41, 171 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 171 },
			["Tycat|nightslayer"] = { 15, 4, 10, 171 },
			["Ryanin|dreamscythe"] = { 8, 5, -42, 138 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 203 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 76 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 108 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 151 },
			["Yodead|nightslayer"] = { 2, 5, -25, 64 },
			["Cream|nightslayer"] = { 5, 0, 9, 35 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 184 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 35 },
			["Willinek|nightslayer"] = { 0, 5, -28, 204 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 351 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 110 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 141 },
			["Creationw|nightslayer"] = { 0, 1, -21, 351 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 13, -21, 171 },
			["Couchman|dreamscythe"] = { 9, 12, 41, 171 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 171 },
			["Tycat|nightslayer"] = { 15, 4, 10, 171 },
			["Ryanin|dreamscythe"] = { 8, 5, -42, 138 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 203 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 76 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 108 },
			["Swackedx|dreamscythe"] = { 6, 2, -20, 151 },
			["Yodead|nightslayer"] = { 2, 5, -25, 64 },
			["Cream|nightslayer"] = { 5, 0, 9, 35 },
			["Cutelilgirl|dreamscythe"] = { 3, 2, 0, 184 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 35 },
			["Willinek|nightslayer"] = { 0, 5, -28, 204 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 351 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 110 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 141 },
			["Creationw|nightslayer"] = { 0, 1, -21, 351 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 13, -21, 171 },
			["Couchman|dreamscythe"] = { 9, 12, 41, 171 },
			["Fannypacker|nightslayer"] = { 15, 4, 11, 171 },
			["Tycat|nightslayer"] = { 15, 4, 10, 171 },
			["Ryanin|dreamscythe"] = { 8, 5, -42, 138 },
			["Swackedx|dreamscythe"] = { 11, 2, -20, 151 },
			["Prettysnéaky|dreamscythe"] = { 8, 3, 36, 203 },
			["Cutelilgirl|dreamscythe"] = { 8, 2, 10, 184 },
			["Duudah|nightslayer"] = { 4, 6, -38, 1318 },
			["Swåcked|nightslayer"] = { 5, 5, 13, 76 },
			["Ferolp|nightslayer"] = { 4, 5, 37, 108 },
			["Yodead|nightslayer"] = { 2, 5, -25, 64 },
			["Cream|nightslayer"] = { 5, 0, 9, 35 },
			["Roguedude|nightslayer"] = { 5, 0, 1, 35 },
			["Willinek|nightslayer"] = { 0, 5, -28, 204 },
			["Neytïrï|dreamscythe"] = { 4, 0, 15, 351 },
			["Peacemanx|nightslayer"] = { 4, 0, 24, 110 },
			["Ariiana|dreamscythe"] = { 3, 0, 6, 141 },
			["Creationw|nightslayer"] = { 0, 1, -21, 351 },
		},
	},
}

