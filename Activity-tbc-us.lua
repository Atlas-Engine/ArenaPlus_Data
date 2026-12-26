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
	built = 1798264713,
	builtText = "2026-12-26 12:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Peacemanx|nightslayer"] = { 5, 0, 12, 34 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 12 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Peacemanx|nightslayer"] = { 5, 0, 12, 34 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 12 },
			["Doobmaxtwo|nightslayer"] = { 2, 0, 16, 159 },
			["Shigekazu|nightslayer"] = { 2, 0, 8, 72 },
			["Triylz|nightslayer"] = { 2, 0, 16, 159 },
			["Wílleh|nightslayer"] = { 2, 0, 8, 72 },
			["Moosedeuce|dreamscythe"] = { 0, 1, -4, 159 },
			["Oracklol|dreamscythe"] = { 0, 1, -7, 159 },
			["Pridiceqt|nightslayer"] = { 0, 1, -5, 159 },
			["Visernx|nightslayer"] = { 0, 1, -5, 159 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Peacemanx|nightslayer"] = { 5, 0, 12, 34 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 12 },
			["Doobmaxtwo|nightslayer"] = { 2, 0, 16, 159 },
			["Shigekazu|nightslayer"] = { 2, 0, 8, 72 },
			["Triylz|nightslayer"] = { 2, 0, 16, 159 },
			["Wílleh|nightslayer"] = { 2, 0, 8, 72 },
			["Moosedeuce|dreamscythe"] = { 0, 1, -4, 159 },
			["Oracklol|dreamscythe"] = { 0, 1, -7, 159 },
			["Pridiceqt|nightslayer"] = { 0, 1, -5, 159 },
			["Visernx|nightslayer"] = { 0, 1, -5, 159 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Peacemanx|nightslayer"] = { 5, 0, 12, 34 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 12 },
			["Doobmaxtwo|nightslayer"] = { 2, 0, 16, 159 },
			["Shigekazu|nightslayer"] = { 2, 0, 8, 72 },
			["Triylz|nightslayer"] = { 2, 0, 16, 159 },
			["Wílleh|nightslayer"] = { 2, 0, 8, 72 },
			["Moosedeuce|dreamscythe"] = { 0, 1, -4, 159 },
			["Oracklol|dreamscythe"] = { 0, 1, -7, 159 },
			["Pridiceqt|nightslayer"] = { 0, 1, -5, 159 },
			["Visernx|nightslayer"] = { 0, 1, -5, 159 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 4, 2, 7, 1258 },
			["Gzlol|dreamscythe"] = { 2, 4, -23, 1239 },
			["Ryanin|dreamscythe"] = { 5, 1, 27, 1302 },
			["Möxie|dreamscythe"] = { 1, 4, -30, 1331 },
			["Peacemanx|nightslayer"] = { 5, 0, 12, 34 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 12 },
			["Doobmaxtwo|nightslayer"] = { 2, 0, 16, 159 },
			["Shigekazu|nightslayer"] = { 2, 0, 8, 72 },
			["Triylz|nightslayer"] = { 2, 0, 16, 159 },
			["Wílleh|nightslayer"] = { 2, 0, 8, 72 },
			["Cakæter|dreamscythe"] = { 0, 1, -12, 1239 },
			["Moosedeuce|dreamscythe"] = { 0, 1, -4, 159 },
			["Oracklol|dreamscythe"] = { 0, 1, -7, 159 },
			["Pridiceqt|nightslayer"] = { 0, 1, -5, 159 },
			["Visernx|nightslayer"] = { 0, 1, -5, 159 },
		},
	},
}

