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
	built = 1796061513,
	builtText = "2026-11-30 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 4, 9, -31, 593 },
			["Ðade|nightslayer"] = { 11, 2, 39, 596 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 671 },
			["Gzlol|dreamscythe"] = { 3, 4, -15, 701 },
			["Notwzbx|dreamscythe"] = { 6, 0, 33, 701 },
			["Ryanin|dreamscythe"] = { 6, 0, 33, 701 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 612 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 665 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ryanin|dreamscythe"] = { 30, 17, -71, 701 },
			["Gzlol|dreamscythe"] = { 19, 16, -21, 701 },
			["Kiyt|dreamscythe"] = { 16, 14, 74, 1154 },
			["Xczv|dreamscythe"] = { 16, 14, -36, 1155 },
			["Notwzbx|dreamscythe"] = { 13, 7, 25, 701 },
			["Couchman|dreamscythe"] = { 4, 9, -31, 593 },
			["Ðade|nightslayer"] = { 11, 2, 39, 596 },
			["Lizzygrey|nightslayer"] = { 8, 3, 40, 832 },
			["Mopz|nightslayer"] = { 8, 3, 36, 825 },
			["Floridachico|nightslayer"] = { 5, 2, 21, 671 },
			["Floridaboi|nightslayer"] = { 5, 0, 20, 612 },
			["Floridaboy|nightslayer"] = { 1, 0, 10, 665 },
			["Probear|nightslayer"] = { 0, 1, -6, 781 },
		},
		[3] = {
			["Nytyny|nightslayer"] = { 4, 0, 16, 782 },
			["Probear|nightslayer"] = { 4, 0, 7, 781 },
			["Showhan|nightslayer"] = { 4, 0, 8, 788 },
		},
	},
}

