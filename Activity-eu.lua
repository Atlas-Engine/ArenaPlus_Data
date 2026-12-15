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
	built = 1797328823,
	builtText = "2026-12-15 05:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kobra|shekzeer"] = { 8, 11, 20, 647 },
			["Madaurmada|shekzeer"] = { 11, 7, -20, 467 },
			["Challedge|garalon"] = { 7, 8, 28, 700 },
			["Elimia|garalon"] = { 7, 8, 28, 697 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 632 },
			["Biggestegoeu|shekzeer"] = { 13, 0, 76, 572 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 627 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 467 },
			["Yhwatch|shekzeer"] = { 11, 0, 59, 562 },
			["Andysgone|shekzeer"] = { 4, 6, -1, 647 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 520 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 525 },
			["Brazqrx|shekzeer"] = { 3, 5, -25, 689 },
			["Savexx|shekzeer"] = { 4, 4, 26, 488 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 543 },
			["Lîllyputaner|everlook"] = { 2, 4, -18, 707 },
			["Sofear|everlook"] = { 4, 2, 40, 530 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 566 },
			["Aereus|shekzeer"] = { 4, 0, 27, 544 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 652 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 647 },
			["Satåna|shekzeer"] = { 1, 1, -16, 507 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 524 },
			["Kream|shekzeer"] = { 0, 1, -4, 534 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 628 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 630 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 591 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 467 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 572 },
			["Yhwatch|shekzeer"] = { 20, 1, 77, 562 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 647 },
			["Kobra|shekzeer"] = { 8, 11, 20, 647 },
			["Challedge|garalon"] = { 7, 11, 4, 700 },
			["Elimia|garalon"] = { 7, 11, 4, 697 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 751 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 808 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 632 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 797 },
			["Betix|shekzeer"] = { 1, 12, -33, 892 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 627 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 467 },
			["Brazqrx|shekzeer"] = { 6, 6, -25, 689 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 520 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 525 },
			["Savexx|shekzeer"] = { 4, 4, 26, 488 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 707 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 734 },
			["Commitment|shekzeer"] = { 2, 4, -23, 733 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 543 },
			["Sofear|everlook"] = { 4, 2, 40, 530 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 566 },
			["Ivonsa|garalon"] = { 3, 2, 9, 925 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 796 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 765 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 765 },
			["Aereus|shekzeer"] = { 4, 0, 27, 544 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 827 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 956 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 652 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 647 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1007 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 837 },
			["Karnex|shekzeer"] = { 1, 1, -8, 827 },
			["Marlk|shekzeer"] = { 1, 1, -7, 1064 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 836 },
			["Mistone|shekzeer"] = { 0, 2, 0, 1187 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 1301 },
			["Rp|shekzeer"] = { 0, 2, -7, 764 },
			["Satåna|shekzeer"] = { 1, 1, -16, 507 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 524 },
			["Bláázé|everlook"] = { 0, 1, -3, 794 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 792 },
			["Kream|shekzeer"] = { 0, 1, -4, 534 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 628 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 630 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 847 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 591 },
		},
	},
}

