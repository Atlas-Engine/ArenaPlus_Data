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
	built = 1798131513,
	builtText = "2026-12-24 11:58 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 20, 20, 74, 615 },
			["Gzlol|dreamscythe"] = { 18, 19, -44, 459 },
			["Morepower|nightslayer"] = { 18, 16, -71, 585 },
			["Doobmaxtwo|nightslayer"] = { 17, 8, 38, 673 },
			["Triylz|nightslayer"] = { 17, 8, 30, 673 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 663 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 662 },
			["Yodead|nightslayer"] = { 11, 9, -73, 581 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 424 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 492 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 552 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 695 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 398 },
			["Albophd|nightslayer"] = { 8, 6, -23, 617 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 617 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 565 },
			["Arpx|nightslayer"] = { 6, 3, -45, 624 },
			["Rjp|nightslayer"] = { 9, 0, 67, 553 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 518 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 585 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 459 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 615 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 673 },
			["Triylz|nightslayer"] = { 23, 11, 35, 673 },
			["Yodead|nightslayer"] = { 18, 12, -71, 581 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 663 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 662 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 722 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 424 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 492 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 552 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 727 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 695 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 398 },
			["Albophd|nightslayer"] = { 8, 6, -23, 617 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 617 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 743 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 743 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 565 },
			["Arpx|nightslayer"] = { 6, 3, -45, 624 },
			["Rjp|nightslayer"] = { 9, 0, 67, 553 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 518 },
		},
	},
}

