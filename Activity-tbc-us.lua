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
	built = 1798095511,
	builtText = "2026-12-24 01:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 20, 20, 74, 15 },
			["Gzlol|dreamscythe"] = { 14, 15, -39, 39 },
			["Morepower|nightslayer"] = { 15, 14, -79, 39 },
			["Yodead|nightslayer"] = { 11, 8, -58, 7 },
			["Albophd|nightslayer"] = { 8, 6, -23, 17 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 17 },
			["Arpx|nightslayer"] = { 6, 3, -45, 24 },
			["Palapapa|nightslayer"] = { 5, 2, -4, 39 },
			["Psilocybé|nightslayer"] = { 1, 1, -11, 39 },
			["Lunyxd|nightslayer"] = { 1, 0, 6, 39 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 20, 20, 74, 15 },
			["Gzlol|dreamscythe"] = { 14, 15, -39, 39 },
			["Morepower|nightslayer"] = { 15, 14, -79, 39 },
			["Doobmaxtwo|nightslayer"] = { 17, 8, 38, 73 },
			["Triylz|nightslayer"] = { 17, 8, 30, 73 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 63 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 62 },
			["Yodead|nightslayer"] = { 11, 8, -58, 7 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 127 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 95 },
			["Albophd|nightslayer"] = { 8, 6, -23, 17 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 17 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 143 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 143 },
			["Xpectdeath|nightslayer"] = { 5, 6, -38, 122 },
			["Arpx|nightslayer"] = { 6, 3, -45, 24 },
			["Palapapa|nightslayer"] = { 5, 2, -4, 39 },
			["Psilocybé|nightslayer"] = { 1, 1, -11, 39 },
			["Lunyxd|nightslayer"] = { 1, 0, 6, 39 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 25, 20, -96, 39 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 15 },
			["Gzlol|dreamscythe"] = { 18, 17, -17, 39 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 73 },
			["Triylz|nightslayer"] = { 23, 11, 35, 73 },
			["Yodead|nightslayer"] = { 18, 11, -56, 7 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 63 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 62 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 122 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 127 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 95 },
			["Albophd|nightslayer"] = { 8, 6, -23, 17 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 17 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 143 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 143 },
			["Arpx|nightslayer"] = { 6, 3, -45, 24 },
			["Palapapa|nightslayer"] = { 5, 2, -4, 39 },
			["Psilocybé|nightslayer"] = { 1, 1, -11, 39 },
			["Lunyxd|nightslayer"] = { 1, 0, 6, 39 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 25, 20, -96, 39 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 15 },
			["Gzlol|dreamscythe"] = { 18, 17, -17, 39 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 73 },
			["Triylz|nightslayer"] = { 23, 11, 35, 73 },
			["Yodead|nightslayer"] = { 18, 11, -56, 7 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 63 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 62 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 122 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 127 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 95 },
			["Albophd|nightslayer"] = { 8, 6, -23, 17 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 17 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 143 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 143 },
			["Arpx|nightslayer"] = { 6, 3, -45, 24 },
			["Palapapa|nightslayer"] = { 5, 2, -4, 39 },
			["Psilocybé|nightslayer"] = { 1, 1, -11, 39 },
			["Lunyxd|nightslayer"] = { 1, 0, 6, 39 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 25, 20, -96, 39 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 15 },
			["Gzlol|dreamscythe"] = { 18, 17, -17, 39 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 73 },
			["Triylz|nightslayer"] = { 23, 11, 35, 73 },
			["Yodead|nightslayer"] = { 18, 11, -56, 7 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 63 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 62 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 122 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 127 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 95 },
			["Albophd|nightslayer"] = { 8, 6, -23, 17 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 17 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 143 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 143 },
			["Arpx|nightslayer"] = { 6, 3, -45, 24 },
			["Palapapa|nightslayer"] = { 5, 2, -4, 39 },
			["Psilocybé|nightslayer"] = { 1, 1, -11, 39 },
			["Lunyxd|nightslayer"] = { 1, 0, 6, 39 },
		},
	},
}

