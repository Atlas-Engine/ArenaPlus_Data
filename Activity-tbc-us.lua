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
	built = 1796450314,
	builtText = "2026-12-05 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Shigekazu|nightslayer"] = { 2, 0, 3, 50 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 5, 5, -1, 160 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 160 },
			["Grazmelkan|dreamscythe"] = { 4, 3, 23, 160 },
			["Quirkydomes|dreamscythe"] = { 4, 3, 23, 160 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 160 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 172 },
			["Pays|nightslayer"] = { 4, 0, 57, 174 },
			["Abreez|nightslayer"] = { 2, 1, -10, 160 },
			["Creationw|nightslayer"] = { 3, 0, 15, 160 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 160 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 50 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 51 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 5, 5, -1, 160 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 160 },
			["Grazmelkan|dreamscythe"] = { 4, 3, 23, 160 },
			["Quirkydomes|dreamscythe"] = { 4, 3, 23, 160 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 160 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 172 },
			["Pays|nightslayer"] = { 4, 0, 57, 174 },
			["Abreez|nightslayer"] = { 2, 1, -10, 160 },
			["Creationw|nightslayer"] = { 3, 0, 15, 160 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 160 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 304 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 254 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 50 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 51 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Fanthom|nightslayer"] = { 5, 5, -1, 160 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 160 },
			["Grazmelkan|dreamscythe"] = { 4, 3, 23, 160 },
			["Quirkydomes|dreamscythe"] = { 4, 3, 23, 160 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 160 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 172 },
			["Pays|nightslayer"] = { 4, 0, 57, 174 },
			["Abreez|nightslayer"] = { 2, 1, -10, 160 },
			["Creationw|nightslayer"] = { 3, 0, 15, 160 },
			["Dembootys|nightslayer"] = { 3, 0, 22, 571 },
			["Duranabolol|nightslayer"] = { 0, 3, -51, 520 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 160 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 304 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 254 },
			["Squinttz|nightslayer"] = { 3, 0, 17, 573 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 50 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 51 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 1421 },
			["Shigekazu|nightslayer"] = { 20, 2, 113, 50 },
			["Wílleh|nightslayer"] = { 20, 2, 113, 51 },
			["Gzlol|dreamscythe"] = { 6, 8, -38, 160 },
			["Yodead|nightslayer"] = { 5, 7, -17, 1421 },
			["Fanthom|nightslayer"] = { 5, 5, -1, 160 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 160 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 1420 },
			["Grazmelkan|dreamscythe"] = { 4, 3, 23, 160 },
			["Quirkydomes|dreamscythe"] = { 4, 3, 23, 160 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 172 },
			["Pays|nightslayer"] = { 4, 0, 57, 174 },
			["Abreez|nightslayer"] = { 2, 1, -10, 160 },
			["Creationw|nightslayer"] = { 3, 0, 15, 160 },
			["Dembootys|nightslayer"] = { 3, 0, 22, 571 },
			["Duranabolol|nightslayer"] = { 0, 3, -51, 520 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 160 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 304 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 254 },
			["Squinttz|nightslayer"] = { 3, 0, 17, 573 },
		},
	},
}

