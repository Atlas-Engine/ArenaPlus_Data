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
	built = 1797336025,
	builtText = "2026-12-15 07:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 640 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 645 },
			["Savexx|shekzeer"] = { 4, 4, 26, 608 },
			["Sofear|everlook"] = { 4, 2, 40, 650 },
			["Biggestegoeu|shekzeer"] = { 3, 0, 10, 692 },
			["Bláckwarrior|shekzeer"] = { 2, 1, 6, 587 },
			["Yhwatch|shekzeer"] = { 3, 0, 9, 682 },
			["Aereus|shekzeer"] = { 2, 0, 19, 664 },
			["Frannkytv|shekzeer"] = { 0, 2, -6, 686 },
			["Királyfickó|shekzeer"] = { 2, 0, 19, 663 },
			["Satåna|shekzeer"] = { 1, 1, -16, 627 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 644 },
			["Kream|shekzeer"] = { 0, 1, -4, 654 },
			["Madaurmada|shekzeer"] = { 0, 1, -14, 587 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 712 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 587 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 692 },
			["Yhwatch|shekzeer"] = { 20, 1, 77, 682 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 767 },
			["Kobra|shekzeer"] = { 8, 11, 20, 767 },
			["Challedge|garalon"] = { 7, 11, 4, 820 },
			["Elimia|garalon"] = { 7, 11, 4, 817 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 871 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 928 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 752 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 917 },
			["Betix|shekzeer"] = { 1, 12, -33, 1012 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 747 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 587 },
			["Brazqrx|shekzeer"] = { 6, 6, -25, 809 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 640 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 645 },
			["Savexx|shekzeer"] = { 4, 4, 26, 608 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 827 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 854 },
			["Commitment|shekzeer"] = { 2, 4, -23, 853 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 663 },
			["Sofear|everlook"] = { 4, 2, 40, 650 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 686 },
			["Ivonsa|garalon"] = { 3, 2, 9, 1045 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 916 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 885 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 885 },
			["Aereus|shekzeer"] = { 4, 0, 27, 664 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 947 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 1077 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 772 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 767 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1127 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 957 },
			["Karnex|shekzeer"] = { 1, 1, -8, 947 },
			["Marlk|shekzeer"] = { 1, 1, -7, 1184 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 956 },
			["Mistone|shekzeer"] = { 0, 2, 0, 1307 },
			["Mosskobold|shekzeer"] = { 0, 2, 0, 1422 },
			["Rp|shekzeer"] = { 0, 2, -7, 884 },
			["Satåna|shekzeer"] = { 1, 1, -16, 627 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 644 },
			["Bláázé|everlook"] = { 0, 1, -3, 914 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 912 },
			["Kream|shekzeer"] = { 0, 1, -4, 654 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 748 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 750 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 967 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 712 },
		},
	},
}

