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
	built = 1798127912,
	builtText = "2026-12-24 10:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Cakæter|dreamscythe"] = { 2, 0, 4, 338 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 20, 20, 74, 555 },
			["Gzlol|dreamscythe"] = { 18, 19, -44, 399 },
			["Morepower|nightslayer"] = { 18, 16, -71, 525 },
			["Doobmaxtwo|nightslayer"] = { 17, 8, 38, 613 },
			["Triylz|nightslayer"] = { 17, 8, 30, 613 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 603 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 602 },
			["Yodead|nightslayer"] = { 11, 9, -73, 521 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 364 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 432 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 492 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 667 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 635 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 338 },
			["Albophd|nightslayer"] = { 8, 6, -23, 557 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 557 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 683 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 683 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 505 },
			["Xpectdeath|nightslayer"] = { 5, 6, -38, 662 },
			["Arpx|nightslayer"] = { 6, 3, -45, 564 },
			["Rjp|nightslayer"] = { 9, 0, 67, 493 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 458 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 525 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 399 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 555 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 613 },
			["Triylz|nightslayer"] = { 23, 11, 35, 613 },
			["Yodead|nightslayer"] = { 18, 12, -71, 521 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 603 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 602 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 662 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 364 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 432 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 492 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 667 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 635 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 338 },
			["Albophd|nightslayer"] = { 8, 6, -23, 557 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 557 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 683 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 683 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 505 },
			["Arpx|nightslayer"] = { 6, 3, -45, 564 },
			["Rjp|nightslayer"] = { 9, 0, 67, 493 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 458 },
		},
	},
}

