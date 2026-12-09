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
	built = 1796788824,
	builtText = "2026-12-08 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Roels|shekzeer"] = { 9, 6, 34, 162 },
			["ßonnießlue|shekzeer"] = { 6, 8, -76, 160 },
			["Yhwatch|shekzeer"] = { 6, 8, -63, 157 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 160 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Yhwatch|shekzeer"] = { 11, 11, -79, 157 },
			["Roels|shekzeer"] = { 11, 7, 29, 162 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 160 },
			["Biggestegoeu|shekzeer"] = { 8, 5, -7, 298 },
			["Frannkytv|shekzeer"] = { 3, 8, -31, 220 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 211 },
			["Betix|shekzeer"] = { 3, 7, -6, 295 },
			["Doublecheese|shekzeer"] = { 2, 7, -43, 279 },
			["Srtx|shekzeer"] = { 2, 7, -34, 280 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 160 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 287 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 287 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 287 },
			["Angrycubanx|shekzeer"] = { 1, 0, 6, 302 },
			["Batix|shekzeer"] = { 0, 1, -2, 261 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 257 },
			["Cavitas|everlook"] = { 1, 0, 8, 289 },
			["Missisclone|shekzeer"] = { 0, 1, 0, 287 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 313 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 261 },
			["Xuen|everlook"] = { 1, 0, 9, 289 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 365 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 157 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 220 },
			["Betix|shekzeer"] = { 7, 12, -15, 295 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 298 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 375 },
			["Flárin|shekzeer"] = { 15, 3, 69, 376 },
			["Roels|shekzeer"] = { 11, 7, 29, 162 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 287 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 160 },
			["Ivonsa|garalon"] = { 7, 8, -33, 423 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 279 },
			["Srtx|shekzeer"] = { 3, 10, -43, 280 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 382 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 381 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 460 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 211 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 392 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 531 },
			["Batix|shekzeer"] = { 4, 5, 12, 261 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 421 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 686 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 373 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 519 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 658 },
			["Yezze|shekzeer"] = { 5, 3, 22, 519 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 160 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 647 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 287 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 683 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 287 },
			["Angrycubanx|shekzeer"] = { 4, 0, 17, 302 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 647 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 287 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 700 },
			["Kream|shekzeer"] = { 2, 0, 8, 467 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 257 },
			["Cavitas|everlook"] = { 1, 0, 8, 289 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 391 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 313 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 261 },
			["Xuen|everlook"] = { 1, 0, 9, 289 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ineo|shekzeer"] = { 15, 15, 30, 365 },
			["Yhwatch|shekzeer"] = { 11, 11, -79, 157 },
			["Frannkytv|shekzeer"] = { 6, 14, -70, 220 },
			["Betix|shekzeer"] = { 7, 12, -15, 295 },
			["Biggestegoeu|shekzeer"] = { 12, 7, -9, 298 },
			["Bakomba|shekzeer"] = { 15, 3, 83, 375 },
			["Flárin|shekzeer"] = { 15, 3, 69, 376 },
			["Roels|shekzeer"] = { 11, 7, 29, 162 },
			["Missisclone|shekzeer"] = { 9, 7, 123, 287 },
			["ßonnießlue|shekzeer"] = { 8, 8, -70, 160 },
			["Ivonsa|garalon"] = { 7, 8, -33, 423 },
			["Doublecheese|shekzeer"] = { 3, 10, -56, 279 },
			["Srtx|shekzeer"] = { 3, 10, -43, 280 },
			["Cõmbustz|shekzeer"] = { 8, 4, 20, 382 },
			["Rainbowrider|shekzeer"] = { 8, 4, 11, 381 },
			["Rainbowrïder|shekzeer"] = { 5, 7, -15, 460 },
			["Holyknightlx|shekzeer"] = { 7, 4, 13, 211 },
			["Királyfickó|shekzeer"] = { 7, 4, 2, 392 },
			["Xasos|mirage-raceway"] = { 4, 7, 54, 531 },
			["Batix|shekzeer"] = { 4, 5, 12, 261 },
			["Triplecheese|shekzeer"] = { 5, 4, 39, 421 },
			["Crazyskill|shekzeer"] = { 3, 5, 3, 686 },
			["Deepfull|shekzeer"] = { 2, 6, -17, 373 },
			["Enjoybro|shekzeer"] = { 5, 3, 37, 519 },
			["Shlouh|shekzeer"] = { 3, 5, 3, 658 },
			["Yezze|shekzeer"] = { 5, 3, 22, 519 },
			["Tpriestlx|shekzeer"] = { 4, 3, 12, 160 },
			["Angrycubanx|shekzeer"] = { 6, 0, 26, 302 },
			["Cherryontop|shekzeer"] = { 4, 2, 70, 647 },
			["Hopedieslast|shekzeer"] = { 4, 2, 33, 287 },
			["Nohealzffs|shekzeer"] = { 4, 2, 43, 683 },
			["Sheidheda|shekzeer"] = { 4, 2, 45, 287 },
			["Qwanya|shekzeer"] = { 3, 0, 15, 647 },
			["Snaredog|shekzeer"] = { 3, 0, 62, 287 },
			["Bibeed|shekzeer"] = { 0, 2, -27, 755 },
			["Jeffkaplan|shekzeer"] = { 2, 0, 40, 700 },
			["Kream|shekzeer"] = { 2, 0, 8, 467 },
			["Cavitaas|ook-ook"] = { 1, 0, 8, 257 },
			["Cavitas|everlook"] = { 1, 0, 8, 289 },
			["Hangaku|shekzeer"] = { 1, 0, 2, 1260 },
			["Minecraftmax|shekzeer"] = { 0, 1, 0, 391 },
			["Repuls|mirage-raceway"] = { 0, 1, -4, 313 },
			["Sixtyzen|everlook"] = { 1, 0, 9, 261 },
			["Xuen|everlook"] = { 1, 0, 9, 289 },
		},
	},
}

