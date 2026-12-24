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
	built = 1798135111,
	builtText = "2026-12-24 12:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Möxie|dreamscythe"] = { 20, 20, 74, 675 },
			["Gzlol|dreamscythe"] = { 18, 19, -44, 519 },
			["Morepower|nightslayer"] = { 18, 16, -71, 645 },
			["Yodead|nightslayer"] = { 11, 9, -73, 641 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 484 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 552 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 612 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 458 },
			["Albophd|nightslayer"] = { 8, 6, -23, 677 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 677 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 625 },
			["Arpx|nightslayer"] = { 6, 3, -45, 684 },
			["Rjp|nightslayer"] = { 9, 0, 67, 613 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 578 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 645 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 519 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 675 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 733 },
			["Triylz|nightslayer"] = { 23, 11, 35, 733 },
			["Yodead|nightslayer"] = { 18, 12, -71, 641 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 723 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 722 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 782 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 484 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 552 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 612 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 787 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 755 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 458 },
			["Albophd|nightslayer"] = { 8, 6, -23, 677 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 677 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 803 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 803 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 625 },
			["Arpx|nightslayer"] = { 6, 3, -45, 684 },
			["Rjp|nightslayer"] = { 9, 0, 67, 613 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 578 },
		},
	},
}

