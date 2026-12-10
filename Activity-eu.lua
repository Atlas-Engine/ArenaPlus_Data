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
	built = 1796886031,
	builtText = "2026-12-10 02:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 0, 3, -19, 288 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 20, -7, 468 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 370 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 378 },
			["Savexx|shekzeer"] = { 10, 12, 12, 288 },
			["Betix|shekzeer"] = { 3, 11, 3, 482 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 536 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 524 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 619 },
			["Flárin|shekzeer"] = { 10, 1, 51, 618 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 524 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 425 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 534 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 603 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 676 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 535 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 676 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 693 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 612 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 612 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 648 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 648 },
			["Ineo|shekzeer"] = { 0, 2, -5, 468 },
			["Batix|shekzeer"] = { 0, 1, -6, 608 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 594 },
			["Cavitas|everlook"] = { 1, 0, 12, 616 },
			["Commitment|shekzeer"] = { 0, 1, -5, 540 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 548 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 594 },
			["Xuen|everlook"] = { 1, 0, 12, 616 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Frannkytv|shekzeer"] = { 7, 25, -26, 468 },
			["Jakamaestro|shekzeer"] = { 17, 7, -32, 370 },
			["ßonnießlue|shekzeer"] = { 17, 7, 12, 378 },
			["Savexx|shekzeer"] = { 10, 12, 12, 288 },
			["Betix|shekzeer"] = { 4, 11, 7, 482 },
			["Hitofzaza|shekzeer"] = { 8, 5, 37, 536 },
			["Ayvara|shekzeer"] = { 5, 6, -18, 524 },
			["Bakomba|shekzeer"] = { 10, 1, 56, 619 },
			["Flárin|shekzeer"] = { 10, 1, 51, 618 },
			["Mythrugun|shekzeer"] = { 5, 6, -18, 524 },
			["Srtx|shekzeer"] = { 7, 3, 27, 736 },
			["Lilrooster|shekzeer"] = { 2, 7, -39, 425 },
			["Zok|shekzeer"] = { 7, 1, 15, 736 },
			["Gitrdone|shekzeer"] = { 3, 4, 3, 534 },
			["Lilfeather|shekzeer"] = { 6, 1, 78, 603 },
			["Marlkx|shekzeer"] = { 3, 4, 16, 676 },
			["Rainbowrïder|shekzeer"] = { 3, 4, 9, 535 },
			["Srtdrippa|everlook"] = { 3, 4, 17, 676 },
			["Rodnichek|shekzeer"] = { 3, 3, 7, 693 },
			["Cõmbustz|shekzeer"] = { 2, 3, -9, 612 },
			["Ivonsa|garalon"] = { 0, 5, -34, 797 },
			["Rainbowrider|shekzeer"] = { 2, 3, -10, 612 },
			["Rofmagex|mirage-raceway"] = { 1, 3, -22, 648 },
			["Sugarbear|shekzeer"] = { 2, 2, 28, 648 },
			["Goagil|shekzeer"] = { 2, 1, 41, 865 },
			["Madaurmada|shekzeer"] = { 2, 1, -3, 828 },
			["Tastemydmg|shekzeer"] = { 0, 3, -30, 742 },
			["Tyralíon|shekzeer"] = { 0, 3, -30, 740 },
			["Anadosova|shekzeer"] = { 0, 2, -4, 861 },
			["Angrycubanx|shekzeer"] = { 0, 2, -17, 762 },
			["Froheostern|shekzeer"] = { 2, 0, 10, 767 },
			["Ineo|shekzeer"] = { 0, 2, -5, 468 },
			["Marlk|shekzeer"] = { 0, 2, -21, 877 },
			["Batix|shekzeer"] = { 0, 1, -6, 608 },
			["Bradorn|shekzeer"] = { 0, 1, 0, 1001 },
			["Cavernicola|garalon"] = { 0, 1, -2, 1031 },
			["Cavitaas|ook-ook"] = { 1, 0, 4, 594 },
			["Cavitas|everlook"] = { 1, 0, 12, 616 },
			["Commitment|shekzeer"] = { 0, 1, -5, 540 },
			["Kream|shekzeer"] = { 1, 0, 3, 1008 },
			["Psyçhosoçial|shekzeer"] = { 0, 1, -6, 548 },
			["Sixtyzen|everlook"] = { 1, 0, 5, 594 },
			["Xuen|everlook"] = { 1, 0, 12, 616 },
		},
	},
}

