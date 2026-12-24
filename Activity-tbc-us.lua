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
	built = 1798138711,
	builtText = "2026-12-24 01:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 12, 7, 14, 544 },
			["Psilocybé|nightslayer"] = { 9, 8, -42, 612 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 518 },
			["Lunyxd|nightslayer"] = { 4, 7, 13, 685 },
			["Palapapa|nightslayer"] = { 10, 1, 51, 672 },
			["Rjp|nightslayer"] = { 9, 0, 67, 673 },
			["Gzlol|dreamscythe"] = { 4, 4, -5, 579 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 638 },
			["Morepower|nightslayer"] = { 3, 2, 8, 705 },
			["Yodead|nightslayer"] = { 0, 1, -15, 701 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 705 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 579 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 735 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 793 },
			["Triylz|nightslayer"] = { 23, 11, 35, 793 },
			["Yodead|nightslayer"] = { 18, 12, -71, 701 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 783 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 782 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 842 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 544 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 612 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 672 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 847 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 815 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 518 },
			["Albophd|nightslayer"] = { 8, 6, -23, 737 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 737 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 863 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 863 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 685 },
			["Arpx|nightslayer"] = { 6, 3, -45, 744 },
			["Rjp|nightslayer"] = { 9, 0, 67, 673 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 638 },
		},
	},
}

