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

ns.ACTIVITY_BY_REGION["tbc-eu"] = {
	built = 1797782358,
	builtText = "2026-12-20 10:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Isityou|spineshatter"] = { 0, 1, -8, 46 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dexorym|spineshatter"] = { 3, 0, 5, 105 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 105 },
			["Isityou|spineshatter"] = { 0, 1, -8, 46 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dexorym|spineshatter"] = { 3, 0, 5, 105 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 105 },
			["Mercatore|spineshatter"] = { 2, 1, 3, 190 },
			["Dexory|spineshatter"] = { 2, 0, 6, 224 },
			["Isityou|spineshatter"] = { 0, 1, -8, 46 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dexorym|spineshatter"] = { 3, 0, 5, 105 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 105 },
			["Mercatore|spineshatter"] = { 2, 1, 3, 190 },
			["Brubru|spineshatter"] = { 0, 2, -41, 589 },
			["Dexory|spineshatter"] = { 2, 0, 6, 224 },
			["Isityou|spineshatter"] = { 0, 1, -8, 46 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 13, -3, 589 },
			["Mblol|spineshatter"] = { 19, 10, -44, 941 },
			["Lolish|spineshatter"] = { 12, 6, 86, 1146 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 1185 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 1185 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 1052 },
			["Corness|thunderstrike"] = { 6, 5, -28, 1092 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 1008 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 1005 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 1072 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 928 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 1009 },
			["Riotx|spineshatter"] = { 8, 3, -33, 928 },
			["Swob|spineshatter"] = { 5, 6, 3, 1005 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 1179 },
			["Icehell|spineshatter"] = { 9, 1, -17, 1179 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 1081 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 1041 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 1068 },
			["Öt|spineshatter"] = { 4, 1, 4, 1309 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 105 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 105 },
			["Mercatore|spineshatter"] = { 2, 1, 3, 190 },
			["Dexory|spineshatter"] = { 2, 0, 6, 224 },
			["Isityou|spineshatter"] = { 0, 2, -10, 46 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 1365 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 1374 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 1005 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 1005 },
			["Quernx|spineshatter"] = { 1, 0, 3, 1157 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 1156 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 1365 },
		},
	},
}

