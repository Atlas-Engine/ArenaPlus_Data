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
	built = 1797346823,
	builtText = "2026-12-15 10:00 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Madapasaax|shekzeer"] = { 4, 1, 5, 47 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 47 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 143 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 47 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 177 },
			["Sofear|everlook"] = { 0, 3, -22, 147 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 47 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 143 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 47 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 177 },
			["Sofear|everlook"] = { 0, 3, -22, 147 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 47 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Savexx|shekzeer"] = { 1, 5, -18, 143 },
			["Madapasaax|shekzeer"] = { 4, 1, 5, 47 },
			["Brazqrx|shekzeer"] = { 1, 2, 6, 177 },
			["Sofear|everlook"] = { 0, 3, -22, 147 },
			["Madaurmada|shekzeer"] = { 1, 0, 7, 47 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Biggestegoeu|shekzeer"] = { 20, 1, 95, 872 },
			["Madaurmada|shekzeer"] = { 13, 8, -15, 47 },
			["Andysgone|shekzeer"] = { 8, 11, 20, 947 },
			["Kobra|shekzeer"] = { 8, 11, 20, 947 },
			["Yhwatch|shekzeer"] = { 18, 1, 71, 862 },
			["Challedge|garalon"] = { 7, 11, 4, 1000 },
			["Elimia|garalon"] = { 7, 11, 4, 997 },
			["Rodnichek|shekzeer"] = { 2, 14, -13, 1051 },
			["Brazqrx|shekzeer"] = { 7, 8, -19, 177 },
			["Enjoybro|shekzeer"] = { 9, 6, 55, 1108 },
			["Jakamaestro|shekzeer"] = { 9, 6, -24, 932 },
			["Shlouh|shekzeer"] = { 9, 6, 76, 1097 },
			["Savexx|shekzeer"] = { 5, 9, 8, 143 },
			["Betix|shekzeer"] = { 1, 12, -33, 1192 },
			["Angrycubanx|shekzeer"] = { 4, 8, -47, 927 },
			["Bláckwarrior|shekzeer"] = { 4, 8, -54, 767 },
			["Talbyfirst|shekzeer"] = { 2, 8, -36, 820 },
			["Twarlx|shekzeer"] = { 2, 8, -46, 825 },
			["Madapasaax|shekzeer"] = { 8, 1, 13, 47 },
			["Sofear|everlook"] = { 4, 5, 18, 147 },
			["Lîllyputaner|everlook"] = { 2, 5, -23, 1007 },
			["Pippilotta|shekzeer"] = { 3, 4, 31, 1034 },
			["Commitment|shekzeer"] = { 2, 4, -23, 1033 },
			["Királyfickó|shekzeer"] = { 6, 0, 40, 843 },
			["Frannkytv|shekzeer"] = { 0, 5, -22, 866 },
			["Ivonsa|garalon"] = { 3, 2, 9, 1225 },
			["Jakamoto|shekzeer"] = { 3, 2, 10, 1096 },
			["Thepríest|mirage-raceway"] = { 4, 1, 36, 1065 },
			["Xladérz|shekzeer"] = { 4, 1, 89, 1065 },
			["Aereus|shekzeer"] = { 4, 0, 27, 844 },
			["Wheelkick|shekzeer"] = { 4, 0, 4, 1256 },
			["Smashbangz|shekzeer"] = { 0, 3, -2, 952 },
			["Tomboy|shekzeer"] = { 1, 2, 0, 947 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1307 },
			["Derxibro|shekzeer"] = { 1, 1, -10, 1137 },
			["Karnex|shekzeer"] = { 1, 1, -8, 1127 },
			["Marlk|shekzeer"] = { 1, 1, -7, 1364 },
			["Missisclone|shekzeer"] = { 1, 1, 11, 1136 },
			["Rp|shekzeer"] = { 0, 2, -7, 1064 },
			["Satåna|shekzeer"] = { 1, 1, -16, 807 },
			["Vêrcêttîx|shekzeer"] = { 1, 1, -15, 824 },
			["Bláázé|everlook"] = { 0, 1, -3, 1094 },
			["Halbelf|ook-ook"] = { 0, 1, -3, 1092 },
			["Kream|shekzeer"] = { 0, 1, -4, 834 },
			["Stivkuling|shekzeer"] = { 0, 1, -3, 928 },
			["Tackiella|shekzeer"] = { 0, 1, -3, 930 },
			["Totrëkk|shekzeer"] = { 0, 1, 0, 1147 },
			["Цианидвектор|flamegor"] = { 0, 1, -6, 891 },
		},
	},
}

