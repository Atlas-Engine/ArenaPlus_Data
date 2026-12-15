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
	built = 1797332425,
	builtText = "2026-12-15 06:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Kobra|shekzeer"] = { 8, 11, 20, 707 },
			["Madaurmada|shekzeer"] = { 11, 7, -20, 527 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 692 },
			["Biggestegoeu|shekzeer"] = { 13, 0, 76, 632 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 687 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 527 },
			["Andysgone|shekzeer"] = { 4, 6, -1, 707 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 580 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 585 },
			["Savexx|shekzeer"] = { 4, 4, 26, 548 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 603 },
			["Sofear|everlook"] = { 4, 2, 40, 590 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 626 },
			["Aereus|shekzeer"] = { 4, 0, 27, 604 },
			["Yhwatch|shekzeer"] = { 4, 0, 16, 622 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 712 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 707 },
			["Satåna|shekzeer"] = { 1, 1, -16, 567 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 584 },
			["Kream|shekzeer"] = { 0, 1, -4, 594 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 688 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 690 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 652 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 527 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 632 },
			["Yhwatch|shekzeer"] = { 20, 1, 77, 622 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 707 },
			["Kobra|shekzeer"] = { 8, 11, 20, 707 },
			["Challedge|garalon"] = { 7, 11, 4, 760 },
			["Elimia|garalon"] = { 7, 11, 4, 757 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 811 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 868 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 692 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 857 },
			["Betix|shekzeer"] = { 1, 12, -33, 952 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 687 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 527 },
			["Brazqrx|shekzeer"] = { 6, 6, -25, 749 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 580 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 585 },
			["Savexx|shekzeer"] = { 4, 4, 26, 548 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 767 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 794 },
			["Commitment|shekzeer"] = { 2, 4, -23, 793 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 603 },
			["Sofear|everlook"] = { 4, 2, 40, 590 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 626 },
			["Ivonsa|garalon"] = { 3, 2, 9, 985 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 856 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 825 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 825 },
			["Aereus|shekzeer"] = { 4, 0, 27, 604 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 887 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 1017 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 712 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 707 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1067 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 897 },
			["Karnex|shekzeer"] = { 1, 1, -8, 887 },
			["Marlk|shekzeer"] = { 1, 1, -7, 1124 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 896 },
			["Mistone|shekzeer"] = { 0, 2, 0, 1247 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 1362 },
			["Rp|shekzeer"] = { 0, 2, -7, 824 },
			["Satåna|shekzeer"] = { 1, 1, -16, 567 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 584 },
			["Bláázé|everlook"] = { 0, 1, -3, 854 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 852 },
			["Kream|shekzeer"] = { 0, 1, -4, 594 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 688 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 690 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 907 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 652 },
		},
	},
}

