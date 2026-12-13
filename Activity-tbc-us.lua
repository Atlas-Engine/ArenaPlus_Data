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
	built = 1797166715,
	builtText = "2026-12-13 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 8, 2, 26, 171 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 220 },
			["Dillytree|dreamscythe"] = { 21, 5, 90, 287 },
			["Gzlol|dreamscythe"] = { 21, 5, 50, 171 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 358 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 358 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 39, 10, 113, 171 },
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 220 },
			["Dillytree|dreamscythe"] = { 21, 5, 90, 287 },
			["Ryanin|dreamscythe"] = { 18, 5, 26, 609 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 711 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 711 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 358 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 358 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 39, 10, 113, 171 },
			["Stunlockshot|nightslayer"] = { 16, 11, 22, 220 },
			["Dillytree|dreamscythe"] = { 21, 5, 90, 287 },
			["Ryanin|dreamscythe"] = { 18, 5, 26, 609 },
			["Kiyt|dreamscythe"] = { 5, 5, -12, 711 },
			["Xczv|dreamscythe"] = { 5, 5, -29, 711 },
			["Shigekazu|nightslayer"] = { 2, 1, -17, 358 },
			["Wílleh|nightslayer"] = { 2, 1, -17, 358 },
		},
	},
}

