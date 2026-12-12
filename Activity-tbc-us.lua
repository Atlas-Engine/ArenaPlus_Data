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
	built = 1797076714,
	builtText = "2026-12-12 06:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Smeld|dreamscythe"] = { 0, 1, -15, 111 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 5, 2, -14, 348 },
			["Yodead|nightslayer"] = { 5, 2, -14, 347 },
			["Shigekazu|nightslayer"] = { 2, 0, 13, 339 },
			["Wílleh|nightslayer"] = { 2, 0, 13, 339 },
			["Couchman|dreamscythe"] = { 1, 0, 11, 240 },
			["Ryanin|dreamscythe"] = { 1, 0, 10, 241 },
			["Smeld|dreamscythe"] = { 0, 1, -15, 111 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 5, 2, -14, 348 },
			["Yodead|nightslayer"] = { 5, 2, -14, 347 },
			["Grazmelkan|dreamscythe"] = { 6, 0, 26, 471 },
			["Neytïrï|dreamscythe"] = { 2, 4, -28, 366 },
			["Quirkydomes|dreamscythe"] = { 6, 0, 26, 480 },
			["Shigekazu|nightslayer"] = { 6, 0, 13, 339 },
			["Wílleh|nightslayer"] = { 6, 0, 13, 339 },
			["Gzlol|dreamscythe"] = { 2, 0, 4, 471 },
			["Zvn|dreamscythe"] = { 2, 0, 2, 471 },
			["Couchman|dreamscythe"] = { 1, 0, 11, 240 },
			["Ryanin|dreamscythe"] = { 1, 0, 10, 241 },
			["Smeld|dreamscythe"] = { 0, 1, -15, 111 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 5, 2, -14, 348 },
			["Yodead|nightslayer"] = { 5, 2, -14, 347 },
			["Grazmelkan|dreamscythe"] = { 6, 0, 26, 471 },
			["Neytïrï|dreamscythe"] = { 2, 4, -28, 366 },
			["Quirkydomes|dreamscythe"] = { 6, 0, 26, 480 },
			["Shigekazu|nightslayer"] = { 6, 0, 13, 339 },
			["Wílleh|nightslayer"] = { 6, 0, 13, 339 },
			["Gzlol|dreamscythe"] = { 2, 0, 4, 471 },
			["Zvn|dreamscythe"] = { 2, 0, 2, 471 },
			["Couchman|dreamscythe"] = { 1, 0, 11, 240 },
			["Ryanin|dreamscythe"] = { 1, 0, 10, 241 },
			["Smeld|dreamscythe"] = { 0, 1, -15, 111 },
		},
	},
}

