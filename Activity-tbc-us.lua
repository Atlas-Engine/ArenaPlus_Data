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
	built = 1798268312,
	builtText = "2026-12-26 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 8, 27, 39 },
			["Ryanin|dreamscythe"] = { 7, 8, -4, 39 },
			["Shigekazu|nightslayer"] = { 1, 0, 5, 46 },
			["Wílleh|nightslayer"] = { 1, 0, 5, 48 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 8, 27, 39 },
			["Ryanin|dreamscythe"] = { 7, 8, -4, 39 },
			["Peacemanx|nightslayer"] = { 5, 0, 12, 94 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 72 },
			["Shigekazu|nightslayer"] = { 3, 0, 13, 46 },
			["Wílleh|nightslayer"] = { 3, 0, 13, 48 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 8, 27, 39 },
			["Ryanin|dreamscythe"] = { 7, 8, -4, 39 },
			["Peacemanx|nightslayer"] = { 5, 0, 12, 94 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 72 },
			["Shigekazu|nightslayer"] = { 3, 0, 13, 46 },
			["Wílleh|nightslayer"] = { 3, 0, 13, 48 },
			["Doobmaxtwo|nightslayer"] = { 2, 0, 16, 219 },
			["Triylz|nightslayer"] = { 2, 0, 16, 219 },
			["Moosedeuce|dreamscythe"] = { 0, 1, -4, 219 },
			["Oracklol|dreamscythe"] = { 0, 1, -7, 219 },
			["Pridiceqt|nightslayer"] = { 0, 1, -5, 219 },
			["Visernx|nightslayer"] = { 0, 1, -5, 219 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 8, 27, 39 },
			["Ryanin|dreamscythe"] = { 7, 8, -4, 39 },
			["Peacemanx|nightslayer"] = { 5, 0, 12, 94 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 72 },
			["Shigekazu|nightslayer"] = { 3, 0, 13, 46 },
			["Wílleh|nightslayer"] = { 3, 0, 13, 48 },
			["Doobmaxtwo|nightslayer"] = { 2, 0, 16, 219 },
			["Triylz|nightslayer"] = { 2, 0, 16, 219 },
			["Moosedeuce|dreamscythe"] = { 0, 1, -4, 219 },
			["Oracklol|dreamscythe"] = { 0, 1, -7, 219 },
			["Pridiceqt|nightslayer"] = { 0, 1, -5, 219 },
			["Visernx|nightslayer"] = { 0, 1, -5, 219 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 9, 12, 4, 39 },
			["Ryanin|dreamscythe"] = { 12, 9, 23, 39 },
			["Couchman|dreamscythe"] = { 4, 2, 7, 1318 },
			["Möxie|dreamscythe"] = { 1, 4, -30, 1391 },
			["Peacemanx|nightslayer"] = { 5, 0, 12, 94 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 72 },
			["Shigekazu|nightslayer"] = { 3, 0, 13, 46 },
			["Wílleh|nightslayer"] = { 3, 0, 13, 48 },
			["Doobmaxtwo|nightslayer"] = { 2, 0, 16, 219 },
			["Triylz|nightslayer"] = { 2, 0, 16, 219 },
			["Cakæter|dreamscythe"] = { 0, 1, -12, 1299 },
			["Moosedeuce|dreamscythe"] = { 0, 1, -4, 219 },
			["Oracklol|dreamscythe"] = { 0, 1, -7, 219 },
			["Pridiceqt|nightslayer"] = { 0, 1, -5, 219 },
			["Visernx|nightslayer"] = { 0, 1, -5, 219 },
		},
	},
}

