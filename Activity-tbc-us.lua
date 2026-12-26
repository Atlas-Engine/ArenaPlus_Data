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
	built = 1798311510,
	builtText = "2026-12-26 01:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 7, 8, 27, 758 },
			["Ryanin|dreamscythe"] = { 7, 8, -4, 758 },
			["Peacemanx|nightslayer"] = { 5, 0, 12, 813 },
			["Rmbrain|nightslayer"] = { 5, 0, 15, 792 },
			["Shigekazu|nightslayer"] = { 3, 0, 13, 766 },
			["Wílleh|nightslayer"] = { 3, 0, 13, 768 },
			["Doobmaxtwo|nightslayer"] = { 2, 0, 16, 938 },
			["Triylz|nightslayer"] = { 2, 0, 16, 938 },
			["Moosedeuce|dreamscythe"] = { 0, 1, -4, 938 },
			["Oracklol|dreamscythe"] = { 0, 1, -7, 938 },
			["Pridiceqt|nightslayer"] = { 0, 1, -5, 938 },
			["Visernx|nightslayer"] = { 0, 1, -5, 938 },
		},
	},
}

