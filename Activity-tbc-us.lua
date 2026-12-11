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
	built = 1796961512,
	builtText = "2026-12-10 10:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 94 },
			["Yodead|nightslayer"] = { 11, 1, 16, 103 },
			["Gzlol|dreamscythe"] = { 1, 8, -42, 171 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 94 },
			["Yodead|nightslayer"] = { 11, 1, 16, 103 },
			["Gzlol|dreamscythe"] = { 1, 9, -45, 171 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 219 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 351 },
			["Triylz|nightslayer"] = { 1, 0, 2, 351 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 11, 1, 7, 94 },
			["Yodead|nightslayer"] = { 11, 1, 16, 103 },
			["Gzlol|dreamscythe"] = { 1, 9, -45, 171 },
			["Ryanin|dreamscythe"] = { 0, 7, -72, 219 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 351 },
			["Triylz|nightslayer"] = { 1, 0, 2, 351 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Gzlol|dreamscythe"] = { 23, 28, -102, 171 },
			["Morepower|nightslayer"] = { 31, 10, 63, 94 },
			["Couchman|dreamscythe"] = { 23, 17, 11, 1288 },
			["Ryanin|dreamscythe"] = { 13, 22, -107, 219 },
			["Notwzbx|dreamscythe"] = { 12, 16, -23, 1251 },
			["Xpectdeath|nightslayer"] = { 17, 3, 64, 1334 },
			["Yodead|nightslayer"] = { 12, 2, -2, 103 },
			["Benjajr|nightslayer"] = { 5, 5, -5, 1431 },
			["Fanthom|nightslayer"] = { 2, 8, 2, 1278 },
			["Redubbed|nightslayer"] = { 2, 8, 2, 1278 },
			["Homewardbone|nightslayer"] = { 0, 4, -50, 1071 },
			["Shutrmcgnome|nightslayer"] = { 3, 1, 8, 1218 },
			["Deanski|nightslayer"] = { 2, 0, 5, 1220 },
			["Egotestical|nightslayer"] = { 0, 2, -19, 1431 },
			["Execuite|nightslayer"] = { 2, 0, 12, 1071 },
			["Hardx|nightslayer"] = { 2, 0, 2, 1222 },
			["Ogclonez|nightslayer"] = { 2, 0, 18, 1071 },
			["Schmoops|nightslayer"] = { 1, 1, 2, 1229 },
			["Doobmax|nightslayer"] = { 1, 0, 2, 351 },
			["Triylz|nightslayer"] = { 1, 0, 2, 351 },
		},
	},
}

