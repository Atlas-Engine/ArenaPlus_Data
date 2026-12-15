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
	built = 1797339624,
	builtText = "2026-12-15 08:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 23 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 57 },
			["Sofear|everlook"] = { 0, 3, -22, 27 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 23 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 57 },
			["Sofear|everlook"] = { 0, 3, -22, 27 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 23 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 57 },
			["Sofear|everlook"] = { 0, 3, -22, 27 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 5, 9, 8, 23 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 700 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 705 },
			["Sofear|everlook"] = { 4, 5, 18, 27 },
			["Bláckwarrior|shekzeer"] = { 2, 1, 6, 647 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 57 },
			["Satåna|shekzeer"] = { 1, 1, -16, 687 },
			["Kream|shekzeer"] = { 0, 1, -4, 714 },
			["Madaurmada|shekzeer"] = { 0, 1, -14, 647 },
			["Vêrcêttîx|shekzeer"] = { 1, 0, 2, 704 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Madaurmada|shekzeer"] = { 14, 8, -14, 647 },
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 752 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 827 },
			["Kobra|shekzeer"] = { 8, 11, 20, 827 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 742 },
			["Challedge|garalon"] = { 7, 11, 4, 880 },
			["Elimia|garalon"] = { 7, 11, 4, 877 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 931 },
			["Brazqrx|shekzeer"] = { 7, 8, -19, 57 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 988 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 812 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 977 },
			["Savexx|shekzeer"] = { 5, 9, 8, 23 },
			["Betix|shekzeer"] = { 1, 12, -33, 1072 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 807 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 647 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 700 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 705 },
			["Sofear|everlook"] = { 4, 5, 18, 27 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 887 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 914 },
			["Commitment|shekzeer"] = { 2, 4, -23, 913 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 723 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 746 },
			["Ivonsa|garalon"] = { 3, 2, 9, 1105 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 976 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 945 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 945 },
			["Aereus|shekzeer"] = { 4, 0, 27, 724 },
			["Madapasaax|shekzeer"] = { 4, 0, 8, 1007 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 1137 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 832 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 827 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1187 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 1017 },
			["Karnex|shekzeer"] = { 1, 1, -8, 1007 },
			["Marlk|shekzeer"] = { 1, 1, -7, 1244 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 1016 },
			["Mistone|shekzeer"] = { 0, 2, 0, 1367 },
			["Rp|shekzeer"] = { 0, 2, -7, 944 },
			["Satåna|shekzeer"] = { 1, 1, -16, 687 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 704 },
			["Bláázé|everlook"] = { 0, 1, -3, 974 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 972 },
			["Kream|shekzeer"] = { 0, 1, -4, 714 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 808 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 810 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 1027 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 771 },
		},
	},
}

