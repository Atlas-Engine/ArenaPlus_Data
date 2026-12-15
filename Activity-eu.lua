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
	built = 1797325237,
	builtText = "2026-12-15 04:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Andysgone|shekzeer"] = { 8, 11, 20, 588 },
			["Kobra|shekzeer"] = { 8, 11, 20, 588 },
			["Madaurmada|shekzeer"] = { 11, 7, -20, 408 },
			["Challedge|garalon"] = { 7, 8, 28, 640 },
			["Elimia|garalon"] = { 7, 8, 28, 638 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 572 },
			["Biggestegoeu|shekzeer"] = { 13, 0, 76, 512 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 568 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 408 },
			["Yhwatch|shekzeer"] = { 11, 1, 43, 502 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 460 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 465 },
			["Brazqrx|shekzeer"] = { 3, 5, -25, 629 },
			["Savexx|shekzeer"] = { 4, 4, 26, 428 },
			["Commitment|shekzeer"] = { 2, 4, -23, 673 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 484 },
			["Lîllyputaner|everlook"] = { 2, 4, -18, 647 },
			["Sofear|everlook"] = { 4, 2, 40, 470 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 506 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 705 },
			["Aereus|shekzeer"] = { 4, 0, 27, 484 },
			["Rodnichek|shekzeer"] = { 1, 2, 17, 691 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 592 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 588 },
			["Pippilotta|shekzeer"] = { 0, 2, -13, 675 },
			["Rp|shekzeer"] = { 0, 2, -7, 704 },
			["Satåna|shekzeer"] = { 1, 1, -16, 447 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 465 },
			["Kream|shekzeer"] = { 0, 1, -4, 474 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 568 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 571 },
			["Thepríest|mirage-raceway"] = { 1, 0, 12, 705 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 532 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 408 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 512 },
			["Yhwatch|shekzeer"] = { 20, 1, 77, 502 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 588 },
			["Kobra|shekzeer"] = { 8, 11, 20, 588 },
			["Challedge|garalon"] = { 7, 11, 4, 640 },
			["Elimia|garalon"] = { 7, 11, 4, 638 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 691 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 748 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 572 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 738 },
			["Betix|shekzeer"] = { 1, 12, -33, 832 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 568 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 408 },
			["Brazqrx|shekzeer"] = { 6, 6, -25, 629 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 460 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 465 },
			["Savexx|shekzeer"] = { 4, 4, 26, 428 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 647 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 675 },
			["Commitment|shekzeer"] = { 2, 4, -23, 673 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 484 },
			["Sofear|everlook"] = { 4, 2, 40, 470 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 506 },
			["Ivonsa|garalon"] = { 3, 2, 9, 865 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 736 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 705 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 705 },
			["Aereus|shekzeer"] = { 4, 0, 27, 484 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 768 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 897 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 592 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 588 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 948 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 778 },
			["Karnex|shekzeer"] = { 1, 1, -8, 768 },
			["Marlk|shekzeer"] = { 1, 1, -7, 1005 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 776 },
			["Mistone|shekzeer"] = { 0, 2, 0, 1128 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 1242 },
			["Rp|shekzeer"] = { 0, 2, -7, 704 },
			["Satåna|shekzeer"] = { 1, 1, -16, 447 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 465 },
			["Bláázé|everlook"] = { 0, 1, -3, 734 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 733 },
			["Kream|shekzeer"] = { 0, 1, -4, 474 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 568 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 571 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 787 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 532 },
		},
	},
}

