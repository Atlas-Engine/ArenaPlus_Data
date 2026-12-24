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
	built = 1798124312,
	builtText = "2026-12-24 09:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 12, 6, 19, 304 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 278 },
			["Gzlol|dreamscythe"] = { 4, 4, -5, 339 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 465 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 339 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 495 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 553 },
			["Triylz|nightslayer"] = { 23, 11, 35, 553 },
			["Yodead|nightslayer"] = { 14, 12, -96, 461 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 543 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 542 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 304 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 372 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 432 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 607 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 575 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 278 },
			["Albophd|nightslayer"] = { 8, 6, -23, 497 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 497 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 623 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 623 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 445 },
			["Xpectdeath|nightslayer"] = { 5, 7, -48, 602 },
			["Arpx|nightslayer"] = { 6, 3, -45, 504 },
			["Rjp|nightslayer"] = { 9, 0, 67, 433 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 398 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 465 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 339 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 495 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 553 },
			["Triylz|nightslayer"] = { 23, 11, 35, 553 },
			["Yodead|nightslayer"] = { 18, 12, -71, 461 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 543 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 542 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 602 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 304 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 372 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 432 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 607 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 575 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 278 },
			["Albophd|nightslayer"] = { 8, 6, -23, 497 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 497 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 623 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 623 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 445 },
			["Arpx|nightslayer"] = { 6, 3, -45, 504 },
			["Rjp|nightslayer"] = { 9, 0, 67, 433 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 398 },
		},
	},
}

