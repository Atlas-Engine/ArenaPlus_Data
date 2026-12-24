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
	built = 1798102714,
	builtText = "2026-12-24 03:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Psilocybé|nightslayer"] = { 9, 8, -42, 12 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 20, 20, 74, 135 },
			["Morepower|nightslayer"] = { 18, 16, -71, 105 },
			["Gzlol|dreamscythe"] = { 14, 15, -39, 159 },
			["Yodead|nightslayer"] = { 11, 9, -73, 101 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 12 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 72 },
			["Albophd|nightslayer"] = { 8, 6, -23, 137 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 137 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 85 },
			["Arpx|nightslayer"] = { 6, 3, -45, 144 },
			["Rjp|nightslayer"] = { 9, 0, 67, 73 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 38 },
			["Couchman|dreamscythe"] = { 0, 1, -5, 98 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 105 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 135 },
			["Gzlol|dreamscythe"] = { 18, 17, -17, 159 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 193 },
			["Triylz|nightslayer"] = { 23, 11, 35, 193 },
			["Yodead|nightslayer"] = { 14, 12, -96, 101 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 183 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 182 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 12 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 72 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 247 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 215 },
			["Albophd|nightslayer"] = { 8, 6, -23, 137 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 137 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 263 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 263 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 85 },
			["Xpectdeath|nightslayer"] = { 5, 7, -48, 242 },
			["Arpx|nightslayer"] = { 6, 3, -45, 144 },
			["Rjp|nightslayer"] = { 9, 0, 67, 73 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 38 },
			["Couchman|dreamscythe"] = { 0, 1, -5, 98 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 105 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 135 },
			["Gzlol|dreamscythe"] = { 18, 17, -17, 159 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 193 },
			["Triylz|nightslayer"] = { 23, 11, 35, 193 },
			["Yodead|nightslayer"] = { 18, 12, -71, 101 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 183 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 182 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 242 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 12 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 72 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 247 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 215 },
			["Albophd|nightslayer"] = { 8, 6, -23, 137 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 137 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 263 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 263 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 85 },
			["Arpx|nightslayer"] = { 6, 3, -45, 144 },
			["Rjp|nightslayer"] = { 9, 0, 67, 73 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 38 },
			["Couchman|dreamscythe"] = { 0, 1, -5, 98 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 105 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 135 },
			["Gzlol|dreamscythe"] = { 18, 17, -17, 159 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 193 },
			["Triylz|nightslayer"] = { 23, 11, 35, 193 },
			["Yodead|nightslayer"] = { 18, 12, -71, 101 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 183 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 182 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 242 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 12 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 72 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 247 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 215 },
			["Albophd|nightslayer"] = { 8, 6, -23, 137 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 137 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 263 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 263 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 85 },
			["Arpx|nightslayer"] = { 6, 3, -45, 144 },
			["Rjp|nightslayer"] = { 9, 0, 67, 73 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 38 },
			["Couchman|dreamscythe"] = { 0, 1, -5, 98 },
		},
	},
}

