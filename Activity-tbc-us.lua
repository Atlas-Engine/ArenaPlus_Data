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
	built = 1798109912,
	builtText = "2026-12-24 05:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Cakæter|dreamscythe"] = { 2, 0, 4, 38 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 12, 6, 19, 64 },
			["Psilocybé|nightslayer"] = { 9, 8, -42, 132 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 38 },
			["Gzlol|dreamscythe"] = { 4, 4, -5, 99 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 158 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 20, 20, 74, 255 },
			["Gzlol|dreamscythe"] = { 18, 19, -44, 99 },
			["Morepower|nightslayer"] = { 18, 16, -71, 225 },
			["Doobmaxtwo|nightslayer"] = { 17, 8, 38, 313 },
			["Triylz|nightslayer"] = { 17, 8, 30, 313 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 303 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 302 },
			["Yodead|nightslayer"] = { 11, 9, -73, 221 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 64 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 132 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 192 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 335 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 38 },
			["Albophd|nightslayer"] = { 8, 6, -23, 257 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 257 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 205 },
			["Arpx|nightslayer"] = { 6, 3, -45, 264 },
			["Rjp|nightslayer"] = { 9, 0, 67, 193 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 158 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 225 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 99 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 255 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 313 },
			["Triylz|nightslayer"] = { 23, 11, 35, 313 },
			["Yodead|nightslayer"] = { 18, 12, -71, 221 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 303 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 302 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 362 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 64 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 132 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 192 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 367 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 335 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 38 },
			["Albophd|nightslayer"] = { 8, 6, -23, 257 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 257 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 383 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 383 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 205 },
			["Arpx|nightslayer"] = { 6, 3, -45, 264 },
			["Rjp|nightslayer"] = { 9, 0, 67, 193 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 158 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 225 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 99 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 255 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 313 },
			["Triylz|nightslayer"] = { 23, 11, 35, 313 },
			["Yodead|nightslayer"] = { 18, 12, -71, 221 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 303 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 302 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 362 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 64 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 132 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 192 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 367 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 335 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 38 },
			["Albophd|nightslayer"] = { 8, 6, -23, 257 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 257 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 383 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 383 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 205 },
			["Arpx|nightslayer"] = { 6, 3, -45, 264 },
			["Rjp|nightslayer"] = { 9, 0, 67, 193 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 158 },
		},
	},
}

