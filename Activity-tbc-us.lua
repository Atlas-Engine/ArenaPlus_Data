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
	built = 1797303513,
	builtText = "2026-12-14 09:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 6, 5, 15, 87 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 91 },
			["Gzlol|dreamscythe"] = { 3, 5, -19, 111 },
			["Fannypacker|nightslayer"] = { 7, 0, 25, 124 },
			["Tycat|nightslayer"] = { 7, 0, 25, 124 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 6, 5, 15, 87 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 91 },
			["Gzlol|dreamscythe"] = { 3, 5, -19, 111 },
			["Fannypacker|nightslayer"] = { 7, 0, 25, 124 },
			["Tycat|nightslayer"] = { 7, 0, 25, 124 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 6, 5, 15, 87 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 91 },
			["Gzlol|dreamscythe"] = { 3, 5, -19, 111 },
			["Fannypacker|nightslayer"] = { 7, 0, 25, 124 },
			["Tycat|nightslayer"] = { 7, 0, 25, 124 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Grazmelkan|dreamscythe"] = { 21, 20, -18, 1191 },
			["Quirkydomes|dreamscythe"] = { 13, 20, -60, 1118 },
			["Gzlol|dreamscythe"] = { 9, 9, -2, 111 },
			["Ryanin|dreamscythe"] = { 10, 6, 11, 1157 },
			["Couchman|dreamscythe"] = { 6, 5, 15, 87 },
			["Dillytree|dreamscythe"] = { 6, 5, -1, 1429 },
			["Notwzbx|dreamscythe"] = { 6, 5, -8, 1371 },
			["Duranabolol|nightslayer"] = { 4, 6, -67, 91 },
			["Rmbrain|nightslayer"] = { 7, 3, -29, 1371 },
			["Peacemanx|nightslayer"] = { 6, 2, -40, 1377 },
			["Fannypacker|nightslayer"] = { 7, 0, 25, 124 },
			["Tycat|nightslayer"] = { 7, 0, 25, 124 },
			["Doobmaxtwo|nightslayer"] = { 2, 1, -16, 1365 },
			["Triylz|nightslayer"] = { 2, 1, -18, 1191 },
			["Xczv|dreamscythe"] = { 2, 1, 2, 1191 },
		},
	},
}

