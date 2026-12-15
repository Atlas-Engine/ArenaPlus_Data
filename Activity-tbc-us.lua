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
	built = 1797299915,
	builtText = "2026-12-14 08:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 6, 5, 15, 27 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 32 },
			["Gzlol|dreamscythe"] = { 3, 5, -19, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 6, 5, 15, 27 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 32 },
			["Gzlol|dreamscythe"] = { 3, 5, -19, 51 },
			["Fannypacker|nightslayer"] = { 7, 0, 25, 64 },
			["Tycat|nightslayer"] = { 7, 0, 25, 64 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 6, 5, 15, 27 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 32 },
			["Gzlol|dreamscythe"] = { 3, 5, -19, 51 },
			["Fannypacker|nightslayer"] = { 7, 0, 25, 64 },
			["Tycat|nightslayer"] = { 7, 0, 25, 64 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 6, 5, 15, 27 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 32 },
			["Gzlol|dreamscythe"] = { 3, 5, -19, 51 },
			["Fannypacker|nightslayer"] = { 7, 0, 25, 64 },
			["Tycat|nightslayer"] = { 7, 0, 25, 64 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 20, -18, 1131 },
			["Quirkydomes|dreamscythe"] = { 13, 20, -60, 1058 },
			["Gzlol|dreamscythe"] = { 9, 9, -2, 51 },
			["Ryanin|dreamscythe"] = { 10, 6, 11, 1097 },
			["Couchman|dreamscythe"] = { 6, 5, 15, 27 },
			["Dillytree|dreamscythe"] = { 6, 5, -1, 1369 },
			["Notwzbx|dreamscythe"] = { 6, 5, -8, 1311 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 32 },
			["Peacemanx|nightslayer"] = { 7, 3, -57, 1317 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 1311 },
			["Fannypacker|nightslayer"] = { 7, 0, 25, 64 },
			["Tycat|nightslayer"] = { 7, 0, 25, 64 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 1305 },
			["Triylz|nightslayer"] = { 2, 1, -18, 1131 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 1131 },
		},
	},
}

