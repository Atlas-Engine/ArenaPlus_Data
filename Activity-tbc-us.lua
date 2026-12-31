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
	built = 1798754313,
	builtText = "2026-12-31 04:58 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Couchman|dreamscythe"] = { 42, 34, 51, 774 },
			["Gzlol|dreamscythe"] = { 34, 30, 191, 760 },
			["Morepower|nightslayer"] = { 35, 19, 95, 877 },
			["Xpectdeath|nightslayer"] = { 33, 19, 119, 876 },
			["Lunyxd|nightslayer"] = { 28, 21, 49, 824 },
			["Psilocybé|nightslayer"] = { 28, 21, -9, 814 },
			["Peacemanx|nightslayer"] = { 26, 12, 60, 970 },
			["Rmbrain|nightslayer"] = { 26, 12, 73, 966 },
			["Faeriejane|nightslayer"] = { 19, 9, 115, 940 },
			["Doobmaxtwo|nightslayer"] = { 15, 12, -17, 862 },
			["Triylz|nightslayer"] = { 15, 12, -17, 862 },
			["Lsj|nightslayer"] = { 12, 11, 66, 760 },
			["Zido|nightslayer"] = { 12, 11, -28, 828 },
			["Castercorner|nightslayer"] = { 16, 5, 194, 969 },
			["Hillarybankz|nightslayer"] = { 6, 12, -27, 1061 },
			["Palapapa|nightslayer"] = { 12, 4, 53, 840 },
			["Ariiana|nightslayer"] = { 9, 6, 7, 940 },
			["Mosquieto|nightslayer"] = { 8, 7, -11, 925 },
			["Reefey|nightslayer"] = { 8, 7, -97, 924 },
			["Swackedlol|nightslayer"] = { 9, 6, 11, 973 },
			["Möxie|dreamscythe"] = { 8, 6, 11, 760 },
			["Shigekazu|nightslayer"] = { 5, 9, -56, 1024 },
			["Wílleh|nightslayer"] = { 5, 9, -56, 1025 },
			["Woodbugz|nightslayer"] = { 5, 7, 15, 1063 },
			["Pridiceqt|nightslayer"] = { 8, 3, 56, 998 },
			["Visernx|nightslayer"] = { 8, 3, 56, 1014 },
			["Fáylaxp|nightslayer"] = { 6, 4, -19, 1120 },
			["Ariiana|dreamscythe"] = { 5, 4, -34, 924 },
			["Ikzmaj|nightslayer"] = { 1, 8, -95, 940 },
			["Scratchie|nightslayer"] = { 1, 8, -93, 940 },
			["Swackedx|dreamscythe"] = { 5, 4, 17, 926 },
			["Wzbx|dreamscythe"] = { 2, 7, -43, 940 },
			["Badzor|nightslayer"] = { 7, 1, 41, 915 },
			["Pae|nightslayer"] = { 2, 6, -26, 935 },
			["Pz|nightslayer"] = { 2, 6, -28, 936 },
			["Rekzor|nightslayer"] = { 5, 3, -5, 840 },
			["Albophd|nightslayer"] = { 1, 6, -60, 1300 },
			["Tehexd|nightslayer"] = { 1, 6, -39, 1300 },
			["Woodbugs|nightslayer"] = { 1, 5, -58, 1120 },
			["Quirkymoans|dreamscythe"] = { 2, 3, -3, 940 },
			["Pizzaghetti|nightslayer"] = { 3, 1, 17, 940 },
			["Slimefeldx|nightslayer"] = { 1, 3, -19, 1120 },
			["Zonixx|nightslayer"] = { 1, 3, -43, 1120 },
			["Chancesxd|nightslayer"] = { 2, 0, 15, 1218 },
			["Grandview|nightslayer"] = { 0, 2, -36, 1010 },
			["Jackodawackö|nightslayer"] = { 2, 0, 22, 1120 },
			["Kamí|nightslayer"] = { 2, 0, 2, 1295 },
			["Onfarm|nightslayer"] = { 0, 2, -19, 1120 },
			["Sneakysean|nightslayer"] = { 0, 2, -19, 940 },
			["Swiftys|dreamscythe"] = { 0, 2, -15, 936 },
			["Willinek|nightslayer"] = { 0, 2, -2, 1189 },
		},
	},
}

