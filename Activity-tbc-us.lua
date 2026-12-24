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
	built = 1798117111,
	builtText = "2026-12-24 07:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Cakæter|dreamscythe"] = { 2, 0, 4, 158 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 12, 7, 14, 184 },
			["Psilocybé|nightslayer"] = { 9, 8, -42, 252 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 158 },
			["Lunyxd|nightslayer"] = { 4, 7, 13, 325 },
			["Palapapa|nightslayer"] = { 10, 1, 51, 312 },
			["Rjp|nightslayer"] = { 9, 0, 67, 313 },
			["Gzlol|dreamscythe"] = { 4, 4, -5, 219 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 278 },
			["Morepower|nightslayer"] = { 3, 2, 8, 345 },
			["Yodead|nightslayer"] = { 0, 1, -15, 341 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 345 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 219 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 375 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 433 },
			["Triylz|nightslayer"] = { 23, 11, 35, 433 },
			["Yodead|nightslayer"] = { 18, 12, -71, 341 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 423 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 422 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 482 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 184 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 252 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 312 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 487 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 455 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 158 },
			["Albophd|nightslayer"] = { 8, 6, -23, 377 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 377 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 503 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 503 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 325 },
			["Arpx|nightslayer"] = { 6, 3, -45, 384 },
			["Rjp|nightslayer"] = { 9, 0, 67, 313 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 278 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 345 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 219 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 375 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 433 },
			["Triylz|nightslayer"] = { 23, 11, 35, 433 },
			["Yodead|nightslayer"] = { 18, 12, -71, 341 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 423 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 422 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 482 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 184 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 252 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 312 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 487 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 455 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 158 },
			["Albophd|nightslayer"] = { 8, 6, -23, 377 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 377 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 503 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 503 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 325 },
			["Arpx|nightslayer"] = { 6, 3, -45, 384 },
			["Rjp|nightslayer"] = { 9, 0, 67, 313 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 278 },
		},
	},
}

