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
	built = 1797166823,
	builtText = "2026-12-13 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 287 },
			["Mud|garalon"] = { 17, 0, 321, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Schaefchen|shekzeer"] = { 19, 3, 174, 287 },
			["Mud|garalon"] = { 17, 0, 321, 287 },
			["Soup|garalon"] = { 1, 3, 18, 408 },
			["Karnex|shekzeer"] = { 1, 1, 7, 647 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 426 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ivonsa|garalon"] = { 13, 13, -1, 844 },
			["Schaefchen|shekzeer"] = { 19, 3, 174, 287 },
			["Frannkytv|shekzeer"] = { 8, 13, 52, 851 },
			["Bozzclqwnx|shekzeer"] = { 9, 10, -45, 922 },
			["Mud|garalon"] = { 17, 0, 321, 287 },
			["Mythrugu|shekzeer"] = { 8, 9, 47, 851 },
			["ßonnießlue|shekzeer"] = { 15, 2, 37, 803 },
			["Yhwatch|shekzeer"] = { 15, 2, 45, 801 },
			["Madaurmada|shekzeer"] = { 10, 5, 19, 827 },
			["Pløgzyx|shekzeer"] = { 13, 1, 103, 740 },
			["Beastfella|garalon"] = { 5, 8, 10, 772 },
			["Dardanët|mirage-raceway"] = { 9, 4, 57, 827 },
			["Syncix|everlook"] = { 9, 4, 57, 950 },
			["Cõmbustz|shekzeer"] = { 7, 4, 37, 862 },
			["Rainbowrider|shekzeer"] = { 7, 4, 31, 862 },
			["Karnex|shekzeer"] = { 2, 8, -73, 647 },
			["Straviouse|hoptallus"] = { 10, 0, 59, 730 },
			["Hexencheriff|garalon"] = { 5, 4, 56, 780 },
			["Keyoo|shekzeer"] = { 2, 5, -9, 806 },
			["Missisclone|shekzeer"] = { 2, 5, -21, 1007 },
			["Вполпинка|flamegor"] = { 4, 3, 11, 843 },
			["Bakomba|shekzeer"] = { 4, 2, -8, 944 },
			["Conservé|shekzeer"] = { 1, 5, -23, 958 },
			["Flárin|shekzeer"] = { 4, 2, -10, 943 },
			["Kostez|shekzeer"] = { 5, 1, 27, 1034 },
			["Thaladra|shekzeer"] = { 5, 1, 50, 1035 },
			["Zabir|everlook"] = { 1, 5, -28, 959 },
			["Brazqrx|shekzeer"] = { 3, 2, 16, 1124 },
			["Lemurians|garalon"] = { 2, 3, 9, 1112 },
			["Sondrish|shekzeer"] = { 3, 2, 14, 1114 },
			["Сенжермэн|flamegor"] = { 2, 3, 8, 1112 },
			["Alesant|shekzeer"] = { 3, 1, 46, 926 },
			["Betix|shekzeer"] = { 0, 4, -12, 1110 },
			["Commitment|shekzeer"] = { 0, 4, -40, 890 },
			["Fünfgizelp|everlook"] = { 3, 1, 57, 923 },
			["Pwaff|shekzeer"] = { 1, 3, -4, 847 },
			["Soup|garalon"] = { 1, 3, 18, 408 },
			["Tarozjebem|garalon"] = { 0, 4, -14, 827 },
			["Thepríest|mirage-raceway"] = { 3, 1, 42, 942 },
			["Xladérz|shekzeer"] = { 3, 1, 70, 936 },
			["Orestis|norushen"] = { 0, 3, -13, 1057 },
			["Srtwhippa|everlook"] = { 0, 3, -34, 1017 },
			["Tenex|norushen"] = { 0, 3, -17, 1032 },
			["Angrycubanx|shekzeer"] = { 2, 0, 6, 1165 },
			["Aoxuss|shekzeer"] = { 0, 2, -27, 827 },
			["Bláckwarrior|shekzeer"] = { 2, 0, 6, 1007 },
			["Bozzclqwn|everlook"] = { 0, 2, 0, 1035 },
			["Carolinaeatr|garalon"] = { 0, 2, -26, 1007 },
			["Dahshi|shekzeer"] = { 0, 2, -24, 937 },
			["Nohealzffs|shekzeer"] = { 0, 2, -25, 827 },
			["Satåna|garalon"] = { 2, 0, 17, 934 },
			["Stopsheep|shekzeer"] = { 0, 2, -18, 938 },
			["Vrctx|shekzeer"] = { 2, 0, 17, 934 },
			["Dkv|garalon"] = { 0, 1, -10, 1089 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 426 },
		},
	},
}

