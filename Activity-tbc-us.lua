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
	built = 1796439518,
	builtText = "2026-12-04 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Indoorcow|nightslayer"] = { 3, 0, 3, 124 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 74 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Duranabolol|nightslayer"] = { 0, 3, -51, 340 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 124 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 74 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dembootys|nightslayer"] = { 3, 0, 22, 391 },
			["Duranabolol|nightslayer"] = { 0, 3, -51, 340 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 124 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 74 },
			["Squinttz|nightslayer"] = { 3, 0, 17, 393 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 8, 17, -78, 1241 },
			["Yodead|nightslayer"] = { 8, 17, -79, 1241 },
			["Shigekazu|nightslayer"] = { 18, 2, 110, 1240 },
			["Wílleh|nightslayer"] = { 18, 2, 110, 1240 },
			["Couchman|dreamscythe"] = { 4, 4, -7, 1240 },
			["Gzlol|dreamscythe"] = { 4, 4, -31, 1240 },
			["Coneily|nightslayer"] = { 3, 3, 9, 1402 },
			["Notwzbx|dreamscythe"] = { 6, 0, 29, 1420 },
			["Thundersháft|nightslayer"] = { 3, 3, 3, 1402 },
			["Dembootys|nightslayer"] = { 3, 0, 22, 391 },
			["Duranabolol|nightslayer"] = { 0, 3, -51, 340 },
			["Indoorcow|nightslayer"] = { 3, 0, 3, 124 },
			["Ryanin|dreamscythe"] = { 2, 1, 0, 74 },
			["Squinttz|nightslayer"] = { 3, 0, 17, 393 },
			["Lekiz|dreamscythe"] = { 0, 1, -8, 1420 },
		},
	},
}

