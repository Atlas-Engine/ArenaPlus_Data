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
	built = 1796223630,
	builtText = "2026-12-02 10:00 AM",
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
			["Ithildrin|mirage-raceway"] = { 17, 21, 33, 768 },
			["Grumpyolbaby|shekzeer"] = { 18, 14, 44, 768 },
			["Savexx|shekzeer"] = { 13, 18, -25, 837 },
			["Aquohard|shekzeer"] = { 8, 16, 39, 1168 },
			["Hanteryaga|shekzeer"] = { 8, 16, 39, 1128 },
			["Hopedieslast|shekzeer"] = { 10, 8, 42, 768 },
			["ßonnießlue|shekzeer"] = { 13, 5, 12, 948 },
			["Yhwatch|shekzeer"] = { 13, 5, 19, 948 },
			["Doublecheese|shekzeer"] = { 6, 11, -84, 963 },
			["Abdiwallahi|shekzeer"] = { 8, 6, 129, 948 },
			["Brazqr|shekzeer"] = { 10, 4, 33, 1108 },
			["Frannkytv|shekzeer"] = { 7, 6, 28, 1018 },
			["Taillung|shekzeer"] = { 11, 2, 30, 1117 },
			["ßlinkd|shekzeer"] = { 8, 4, 33, 1108 },
			["Tastemydmg|shekzeer"] = { 6, 6, 17, 1196 },
			["Tyralíon|shekzeer"] = { 6, 6, 17, 1196 },
			["Bakomba|shekzeer"] = { 5, 5, 24, 1018 },
			["Flárín|shekzeer"] = { 5, 5, 43, 1014 },
			["Xpa|everlook"] = { 1, 9, -85, 1056 },
			["Madapasaax|shekzeer"] = { 6, 2, 27, 948 },
			["Madaurmada|shekzeer"] = { 5, 3, -50, 1308 },
			["Rainbôwrider|shekzeer"] = { 3, 5, -9, 1040 },
			["Sumtinrother|shekzeer"] = { 3, 5, -9, 1040 },
			["Batix|shekzeer"] = { 1, 6, -19, 996 },
			["Brazqrx|shekzeer"] = { 4, 3, 10, 1047 },
			["Ivonsa|garalon"] = { 4, 3, 31, 1048 },
			["Makkezi|shekzeer"] = { 1, 6, -13, 1223 },
			["Satåna|garalon"] = { 7, 0, 47, 1006 },
			["Vrctx|shekzeer"] = { 7, 0, 47, 1006 },
			["Ziggemaster|shekzeer"] = { 1, 6, -11, 1223 },
			["Dopeboyxd|shekzeer"] = { 2, 3, 44, 948 },
			["Kakalocko|shekzeer"] = { 2, 3, 7, 1128 },
			["Kream|shekzeer"] = { 4, 1, 55, 820 },
			["Madaurpapa|shekzeer"] = { 5, 0, 21, 1128 },
			["Nightstream|hoptallus"] = { 2, 3, 9, 1128 },
			["Pizzapizza|shekzeer"] = { 2, 3, -9, 1132 },
			["Prayzthebozz|everlook"] = { 1, 4, 19, 1090 },
			["Yezze|garalon"] = { 1, 4, -32, 1091 },
			["Btix|shekzeer"] = { 1, 3, 21, 1145 },
			["Gitrdone|shekzeer"] = { 2, 2, 8, 1005 },
			["Heallnah|shekzeer"] = { 0, 4, -33, 1186 },
			["Rainbowrïder|shekzeer"] = { 2, 2, 8, 1005 },
			["Enjoybro|shekzeer"] = { 1, 2, 8, 1107 },
			["Katkota|shekzeer"] = { 3, 0, 33, 1128 },
			["Betix|shekzeer"] = { 0, 2, -10, 948 },
			["Idontflinch|garalon"] = { 2, 0, 19, 948 },
			["Nohealingyou|shekzeer"] = { 0, 2, 0, 948 },
			["Srtwhippa|everlook"] = { 2, 0, 25, 1090 },
			["Tilirao|mirage-raceway"] = { 0, 2, -3, 768 },
			["Cavitas|everlook"] = { 0, 1, -10, 1050 },
			["Commitment|shekzeer"] = { 0, 1, -9, 1006 },
			["Orestis|norushen"] = { 0, 1, -2, 1307 },
			["Xuen|everlook"] = { 0, 1, -9, 948 },
		},
		[2] = {
			["Holylax|garalon"] = { 8, 1, 30, 1308 },
			["Гаррош|flamegor"] = { 8, 1, 36, 1308 },
			["Gnomitta|hoptallus"] = { 0, 8, 0, 1290 },
			["Screwella|firemaw"] = { 0, 8, 0, 1308 },
			["Lazinka|norushen"] = { 6, 1, 23, 1308 },
			["Skorpiys|norushen"] = { 2, 0, 8, 1308 },
			["Derxibro|shekzeer"] = { 1, 0, 4, 1335 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1326 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 1335 },
		},
	},
}

