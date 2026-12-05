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
	built = 1796443116,
	builtText = "2026-12-04 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 5, 5, -1, 40 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 40 },
			["Grazmelkan|dreamscythe"] = { 4, 3, 23, 40 },
			["Quirkydomes|dreamscythe"] = { 4, 3, 23, 40 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 40 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 52 },
			["Pays|nightslayer"] = { 4, 0, 57, 54 },
			["Abreez|nightslayer"] = { 2, 1, -10, 40 },
			["Creationw|nightslayer"] = { 3, 0, 15, 40 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 40 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 5, 5, -1, 40 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 40 },
			["Grazmelkan|dreamscythe"] = { 4, 3, 23, 40 },
			["Quirkydomes|dreamscythe"] = { 4, 3, 23, 40 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 40 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 52 },
			["Pays|nightslayer"] = { 4, 0, 57, 54 },
			["Abreez|nightslayer"] = { 2, 1, -10, 40 },
			["Creationw|nightslayer"] = { 3, 0, 15, 40 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 40 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 134 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 5, 5, -1, 40 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 40 },
			["Grazmelkan|dreamscythe"] = { 4, 3, 23, 40 },
			["Quirkydomes|dreamscythe"] = { 4, 3, 23, 40 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 40 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 52 },
			["Pays|nightslayer"] = { 4, 0, 57, 54 },
			["Abreez|nightslayer"] = { 2, 1, -10, 40 },
			["Creationw|nightslayer"] = { 3, 0, 15, 40 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 40 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 184 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 134 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 5, 5, -1, 40 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 40 },
			["Grazmelkan|dreamscythe"] = { 4, 3, 23, 40 },
			["Quirkydomes|dreamscythe"] = { 4, 3, 23, 40 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 40 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 52 },
			["Pays|nightslayer"] = { 4, 0, 57, 54 },
			["Abreez|nightslayer"] = { 2, 1, -10, 40 },
			["Creationw|nightslayer"] = { 3, 0, 15, 40 },
			["Dembootys|nightslayer"] = { 3, 0, 22, 451 },
			["Duranabolol|nightslayer"] = { 0, 3, -51, 400 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 40 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 184 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 134 },
			["Squinttz|nightslayer"] = { 3, 0, 17, 453 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 1301 },
			["Yodead|nightslayer"] = { 8, 17, -79, 1301 },
			["Shigekazu|nightslayer"] = { 18, 2, 110, 1300 },
			["Wílleh|nightslayer"] = { 18, 2, 110, 1300 },
			["Gzlol|dreamscythe"] = { 6, 8, -38, 40 },
			["Fanthom|nightslayer"] = { 5, 5, -1, 40 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 40 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 1300 },
			["Grazmelkan|dreamscythe"] = { 4, 3, 23, 40 },
			["Quirkydomes|dreamscythe"] = { 4, 3, 23, 40 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 52 },
			["Pays|nightslayer"] = { 4, 0, 57, 54 },
			["Abreez|nightslayer"] = { 2, 1, -10, 40 },
			["Creationw|nightslayer"] = { 3, 0, 15, 40 },
			["Dembootys|nightslayer"] = { 3, 0, 22, 451 },
			["Duranabolol|nightslayer"] = { 0, 3, -51, 400 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 40 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 184 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 134 },
			["Squinttz|nightslayer"] = { 3, 0, 17, 453 },
		},
	},
}

