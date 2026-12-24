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
	built = 1798149511,
	builtText = "2026-12-24 04:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Cakæter|dreamscythe"] = { 2, 0, 4, 698 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Morepower|nightslayer"] = { 28, 22, -88, 885 },
			["Gzlol|dreamscythe"] = { 22, 21, -22, 759 },
			["Möxie|dreamscythe"] = { 20, 20, 74, 915 },
			["Doobmaxtwo|nightslayer"] = { 23, 11, 47, 973 },
			["Triylz|nightslayer"] = { 23, 11, 35, 973 },
			["Yodead|nightslayer"] = { 18, 12, -71, 881 },
			["Shigekazu|nightslayer"] = { 11, 10, 2, 963 },
			["Wílleh|nightslayer"] = { 11, 10, 2, 962 },
			["Xpectdeath|nightslayer"] = { 10, 10, -56, 1022 },
			["Couchman|dreamscythe"] = { 12, 7, 14, 724 },
			["Psilocybé|nightslayer"] = { 10, 9, -53, 792 },
			["Palapapa|nightslayer"] = { 15, 3, 47, 852 },
			["Peacemanx|nightslayer"] = { 11, 6, 21, 1027 },
			["Rmbrain|nightslayer"] = { 11, 6, 36, 995 },
			["Cakæter|dreamscythe"] = { 10, 6, 24, 698 },
			["Albophd|nightslayer"] = { 8, 6, -23, 917 },
			["Tehexd|nightslayer"] = { 8, 6, 34, 917 },
			["Fanthom|nightslayer"] = { 7, 6, 19, 1043 },
			["Redubbed|nightslayer"] = { 7, 6, 19, 1043 },
			["Lunyxd|nightslayer"] = { 5, 7, 19, 865 },
			["Arpx|nightslayer"] = { 6, 3, -45, 924 },
			["Rjp|nightslayer"] = { 9, 0, 67, 853 },
			["Lunytoon|nightslayer"] = { 5, 2, -11, 818 },
		},
	},
}

