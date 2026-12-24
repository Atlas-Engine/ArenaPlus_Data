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
	built = 1798099113,
	builtText = "2026-12-24 02:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Lunyxd|nightslayer"] = { 4, 7, 13, 25 },
			["Palapapa|nightslayer"] = { 10, 1, 51, 12 },
			["Rjp|nightslayer"] = { 9, 0, 67, 13 },
			["Morepower|nightslayer"] = { 3, 2, 8, 45 },
			["Couchman|dreamscythe"] = { 0, 1, -5, 38 },
			["Yodead|nightslayer"] = { 0, 1, -15, 41 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 20, 20, 74, 75 },
			["Morepower|nightslayer"] = { 18, 16, -71, 45 },
			["Gzlol|dreamscythe"] = { 14, 15, -39, 99 },
			["Doobmaxtwo|nightslayer"] = { 17, 8, 38, 133 },
			["Triylz|nightslayer"] = { 17, 8, 30, 133 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 123 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 122 },
			["Yodead|nightslayer"] = { 11, 9, -73, 41 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 12 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 155 },
			["Albophd|nightslayer"] = { 8, 6, -23, 77 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 77 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 25 },
			["Arpx|nightslayer"] = { 6, 3, -45, 84 },
			["Rjp|nightslayer"] = { 9, 0, 67, 13 },
			["Psilocybé|nightslayer"] = { 1, 1, -11, 99 },
			["Couchman|dreamscythe"] = { 0, 1, -5, 38 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 45 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 75 },
			["Gzlol|dreamscythe"] = { 18, 17, -17, 99 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 133 },
			["Triylz|nightslayer"] = { 23, 11, 35, 133 },
			["Yodead|nightslayer"] = { 18, 12, -71, 41 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 123 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 122 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 182 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 12 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 187 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 155 },
			["Albophd|nightslayer"] = { 8, 6, -23, 77 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 77 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 203 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 203 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 25 },
			["Arpx|nightslayer"] = { 6, 3, -45, 84 },
			["Rjp|nightslayer"] = { 9, 0, 67, 13 },
			["Psilocybé|nightslayer"] = { 1, 1, -11, 99 },
			["Couchman|dreamscythe"] = { 0, 1, -5, 38 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 45 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 75 },
			["Gzlol|dreamscythe"] = { 18, 17, -17, 99 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 133 },
			["Triylz|nightslayer"] = { 23, 11, 35, 133 },
			["Yodead|nightslayer"] = { 18, 12, -71, 41 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 123 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 122 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 182 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 12 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 187 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 155 },
			["Albophd|nightslayer"] = { 8, 6, -23, 77 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 77 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 203 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 203 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 25 },
			["Arpx|nightslayer"] = { 6, 3, -45, 84 },
			["Rjp|nightslayer"] = { 9, 0, 67, 13 },
			["Psilocybé|nightslayer"] = { 1, 1, -11, 99 },
			["Couchman|dreamscythe"] = { 0, 1, -5, 38 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 45 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 75 },
			["Gzlol|dreamscythe"] = { 18, 17, -17, 99 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 133 },
			["Triylz|nightslayer"] = { 23, 11, 35, 133 },
			["Yodead|nightslayer"] = { 18, 12, -71, 41 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 123 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 122 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 182 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 12 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 187 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 155 },
			["Albophd|nightslayer"] = { 8, 6, -23, 77 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 77 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 203 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 203 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 25 },
			["Arpx|nightslayer"] = { 6, 3, -45, 84 },
			["Rjp|nightslayer"] = { 9, 0, 67, 13 },
			["Psilocybé|nightslayer"] = { 1, 1, -11, 99 },
			["Couchman|dreamscythe"] = { 0, 1, -5, 38 },
		},
	},
}

