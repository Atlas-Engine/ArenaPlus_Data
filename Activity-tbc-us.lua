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
	built = 1796464712,
	builtText = "2026-12-05 04:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 18, 2, 68, 211 },
			["Quirkydomes|dreamscythe"] = { 18, 2, 66, 207 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 290 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 291 },
			["Dembootys|nightslayer"] = { 0, 1, -13, 214 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 22, 5, 91, 211 },
			["Quirkydomes|dreamscythe"] = { 22, 5, 89, 207 },
			["Fanthom|nightslayer"] = { 5, 5, -1, 400 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 400 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 400 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 412 },
			["Pays|nightslayer"] = { 4, 0, 57, 413 },
			["Abreez|nightslayer"] = { 2, 1, -10, 400 },
			["Creationw|nightslayer"] = { 3, 0, 15, 400 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 400 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 544 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 494 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 290 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 291 },
			["Dembootys|nightslayer"] = { 0, 1, -13, 214 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 22, 5, 91, 211 },
			["Quirkydomes|dreamscythe"] = { 22, 5, 89, 207 },
			["Fanthom|nightslayer"] = { 5, 5, -1, 400 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 400 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 400 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 412 },
			["Dembootys|nightslayer"] = { 3, 1, 9, 214 },
			["Pays|nightslayer"] = { 4, 0, 57, 413 },
			["Abreez|nightslayer"] = { 2, 1, -10, 400 },
			["Creationw|nightslayer"] = { 3, 0, 15, 400 },
			["Duranabolol|nightslayer"] = { 0, 3, -51, 760 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 400 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 544 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 494 },
			["Squinttz|nightslayer"] = { 3, 0, 17, 813 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 290 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 291 },
		},
	},
}

