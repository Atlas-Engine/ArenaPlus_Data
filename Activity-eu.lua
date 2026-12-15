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
	built = 1797343233,
	builtText = "2026-12-15 09:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 83 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 117 },
			["Sofear|everlook"] = { 0, 3, -22, 88 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 83 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 117 },
			["Sofear|everlook"] = { 0, 3, -22, 88 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 83 },
			["Bláckwarrior|shekzeer"] = { 2, 1, 6, 708 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 117 },
			["Sofear|everlook"] = { 0, 3, -22, 88 },
			["Madaurmada|shekzeer"] = { 0, 1, -14, 708 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 708 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 812 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 888 },
			["Kobra|shekzeer"] = { 8, 11, 20, 888 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 802 },
			["Challedge|garalon"] = { 7, 11, 4, 940 },
			["Elimia|garalon"] = { 7, 11, 4, 938 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 991 },
			["Brazqrx|shekzeer"] = { 7, 8, -19, 117 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 1048 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 872 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 1037 },
			["Savexx|shekzeer"] = { 5, 9, 8, 83 },
			["Betix|shekzeer"] = { 1, 12, -33, 1132 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 868 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 708 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 760 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 765 },
			["Sofear|everlook"] = { 4, 5, 18, 88 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 947 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 974 },
			["Commitment|shekzeer"] = { 2, 4, -23, 973 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 784 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 806 },
			["Ivonsa|garalon"] = { 3, 2, 9, 1165 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 1036 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 1005 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 1005 },
			["Aereus|shekzeer"] = { 4, 0, 27, 784 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 1068 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 1197 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 892 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 888 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1248 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 1077 },
			["Karnex|shekzeer"] = { 1, 1, -8, 1068 },
			["Marlk|shekzeer"] = { 1, 1, -7, 1305 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 1076 },
			["Mistone|shekzeer"] = { 0, 2, 0, 1428 },
			["Rp|shekzeer"] = { 0, 2, -7, 1004 },
			["Satåna|shekzeer"] = { 1, 1, -16, 747 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 765 },
			["Bláázé|everlook"] = { 0, 1, -3, 1034 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 1033 },
			["Kream|shekzeer"] = { 0, 1, -4, 774 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 868 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 870 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 1087 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 832 },
		},
	},
}

