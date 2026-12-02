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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1796212823,
	builtText = "2026-12-02 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 3, 4, -24, 656 },
			["Grumpyolbaby|shekzeer"] = { 4, 1, 19, 587 },
			["Hopedieslast|shekzeer"] = { 4, 1, 30, 587 },
			["Ithildrin|mirage-raceway"] = { 2, 3, -2, 587 },
			["Kream|shekzeer"] = { 1, 1, 7, 640 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 587 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 587 },
			["Savexx|shekzeer"] = { 13, 18, -25, 656 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 988 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 947 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 587 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 767 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 767 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 782 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 767 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 928 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 837 },
			["Taillung|shekzeer"] = { 11, 2, 30, 937 },
			["Bakomba|shekzeer"] = { 7, 5, 28, 838 },
			["Flárín|shekzeer"] = { 7, 5, 47, 833 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 928 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 1016 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 1016 },
			["Xpa|everlook"] = { 1, 9, -85, 876 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 767 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 1127 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 860 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 860 },
			["Batix|shekzeer"] = { 1, 6, -19, 816 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 867 },
			["Ivonsa|garalon"] = { 4, 3, 31, 868 },
			["Kream|shekzeer"] = { 4, 3, 53, 640 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 1043 },
			["Satåna|garalon"] = { 7, 0, 47, 826 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 826 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 1043 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 767 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 947 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 947 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 947 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 952 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 910 },
			["Yezze|garalon"] = { 1, 4, -32, 911 },
			["Btix|shekzeer"] = { 1, 3, 21, 965 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 825 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 1006 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 825 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 927 },
			["Katkota|shekzeer"] = { 3, 0, 33, 947 },
			["Betix|shekzeer"] = { 0, 2, -10, 767 },
			["Crazyskiill|shekzeer"] = { 0, 2, -2, 1276 },
			["Idontflinch|garalon"] = { 2, 0, 19, 767 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 767 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 910 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 587 },
			["Cavitas|everlook"] = { 0, 1, -10, 870 },
			["Commitment|shekzeer"] = { 0, 1, -9, 826 },
			["Orestis|norushen"] = { 0, 1, -2, 1127 },
			["Xuen|everlook"] = { 0, 1, -9, 767 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 1127 },
			["Гаррош|flamegor"] = { 8, 1, 36, 1127 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 1110 },
			["Screwella|firemaw"] = { 0, 8, 0, 1127 },
			["Lazinka|norushen"] = { 6, 1, 23, 1127 },
			["Skorpiys|norushen"] = { 2, 0, 8, 1127 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 1155 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1146 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1155 },
		},
	},
}

