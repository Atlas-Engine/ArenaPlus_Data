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
	built = 1796457513,
	builtText = "2026-12-05 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 18, 2, 68, 91 },
			["Quirkydomes|dreamscythe"] = { 18, 2, 66, 87 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 170 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 171 },
			["Dembootys|nightslayer"] = { 0, 1, -13, 94 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 22, 5, 91, 91 },
			["Quirkydomes|dreamscythe"] = { 22, 5, 89, 87 },
			["Fanthom|nightslayer"] = { 5, 5, -1, 280 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 280 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 280 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 292 },
			["Pays|nightslayer"] = { 4, 0, 57, 293 },
			["Abreez|nightslayer"] = { 2, 1, -10, 280 },
			["Creationw|nightslayer"] = { 3, 0, 15, 280 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 280 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 170 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 171 },
			["Dembootys|nightslayer"] = { 0, 1, -13, 94 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 22, 5, 91, 91 },
			["Quirkydomes|dreamscythe"] = { 22, 5, 89, 87 },
			["Fanthom|nightslayer"] = { 5, 5, -1, 280 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 280 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 280 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 292 },
			["Dembootys|nightslayer"] = { 3, 1, 9, 94 },
			["Pays|nightslayer"] = { 4, 0, 57, 293 },
			["Abreez|nightslayer"] = { 2, 1, -10, 280 },
			["Creationw|nightslayer"] = { 3, 0, 15, 280 },
			["Duranabolol|nightslayer"] = { 0, 3, -51, 640 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 280 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 424 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 374 },
			["Squinttz|nightslayer"] = { 3, 0, 17, 693 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 170 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 171 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 22, 5, 91, 91 },
			["Quirkydomes|dreamscythe"] = { 22, 5, 89, 87 },
			["Fanthom|nightslayer"] = { 5, 5, -1, 280 },
			["Redubbed|nightslayer"] = { 5, 5, -1, 280 },
			["Gzlol|dreamscythe"] = { 2, 4, -7, 280 },
			["Allbirds|nightslayer"] = { 4, 0, 4, 292 },
			["Dembootys|nightslayer"] = { 3, 1, 9, 94 },
			["Pays|nightslayer"] = { 4, 0, 57, 293 },
			["Abreez|nightslayer"] = { 2, 1, -10, 280 },
			["Creationw|nightslayer"] = { 3, 0, 15, 280 },
			["Duranabolol|nightslayer"] = { 0, 3, -51, 640 },
			["Hotrae|nightslayer"] = { 2, 1, -10, 280 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 424 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 374 },
			["Squinttz|nightslayer"] = { 3, 0, 17, 693 },
			["Shigekazu|nightslayer"] = { 2, 0, 3, 170 },
			["Wílleh|nightslayer"] = { 2, 0, 3, 171 },
		},
	},
}

