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
	built = 1796871624,
	builtText = "2026-12-09 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 3, -19, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Jakamaestro|shekzeer"] = { 3, 0, 14, 129 },
			["Savexx|shekzeer"] = { 0, 3, -19, 47 },
			["ßonnießlue|shekzeer"] = { 3, 0, 16, 138 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 10, 12, 12, 47 },
			["Jakamaestro|shekzeer"] = { 15, 5, -18, 129 },
			["ßonnießlue|shekzeer"] = { 15, 5, 17, 138 },
			["Frannkytv|shekzeer"] = { 3, 12, -18, 227 },
			["Betix|shekzeer"] = { 3, 11, 3, 242 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 296 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 284 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 284 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 184 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 294 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 294 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 354 },
			["Commitment|shekzeer"] = { 0, 1, -5, 300 },
			["Ineo|shekzeer"] = { 0, 1, -2, 227 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 307 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 354 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 227 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 129 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 138 },
			["Savexx|shekzeer"] = { 10, 12, 12, 47 },
			["Betix|shekzeer"] = { 3, 11, 3, 242 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 296 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 284 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 379 },
			["Flárin|shekzeer"] = { 10, 1, 51, 378 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 284 },
			["Srtx|shekzeer"] = { 7, 3, 27, 496 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 184 },
			["Zok|shekzeer"] = { 7, 1, 15, 496 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 294 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 362 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 436 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 294 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 436 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 453 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 372 },
			["Ivonsa|garalon"] = { 0, 5, -34, 557 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 372 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 407 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 407 },
			["Goagil|shekzeer"] = { 2, 1, 41, 625 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 587 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 502 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 500 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 621 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 521 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 527 },
			["Ineo|shekzeer"] = { 0, 2, -5, 227 },
			["Marlk|shekzeer"] = { 0, 2, -21, 637 },
			["Batix|shekzeer"] = { 0, 1, -6, 368 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 354 },
			["Cavitas|everlook"] = { 1, 0, 12, 376 },
			["Commitment|shekzeer"] = { 0, 1, -5, 300 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 307 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 354 },
			["Xuen|everlook"] = { 1, 0, 12, 376 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 227 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 129 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 138 },
			["Savexx|shekzeer"] = { 10, 12, 12, 47 },
			["Betix|shekzeer"] = { 4, 11, 7, 242 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 296 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 284 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 379 },
			["Flárin|shekzeer"] = { 10, 1, 51, 378 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 284 },
			["Srtx|shekzeer"] = { 7, 3, 27, 496 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 184 },
			["Zok|shekzeer"] = { 7, 1, 15, 496 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 294 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 362 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 436 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 294 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 436 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 453 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 372 },
			["Ivonsa|garalon"] = { 0, 5, -34, 557 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 372 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 407 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 407 },
			["Goagil|shekzeer"] = { 2, 1, 41, 625 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 587 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 502 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 500 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 621 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 521 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 527 },
			["Ineo|shekzeer"] = { 0, 2, -5, 227 },
			["Marlk|shekzeer"] = { 0, 2, -21, 637 },
			["Batix|shekzeer"] = { 0, 1, -6, 368 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 761 },
			["Cavernicola|garalon"] = { 0, 1, -2, 791 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 354 },
			["Cavitas|everlook"] = { 1, 0, 12, 376 },
			["Commitment|shekzeer"] = { 0, 1, -5, 300 },
			["Kream|shekzeer"] = { 1, 0, 3, 767 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 307 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 354 },
			["Xuen|everlook"] = { 1, 0, 12, 376 },
		},
	},
}

