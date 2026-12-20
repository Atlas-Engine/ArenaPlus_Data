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
	built = 1797785959,
	builtText = "2026-12-20 11:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mercatore|spineshatter"] = { 0, 1, -4, 17 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dexorym|spineshatter"] = { 3, 0, 5, 165 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 165 },
			["Isityou|spineshatter"] = { 0, 1, -8, 106 },
			["Mercatore|spineshatter"] = { 0, 1, -4, 17 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mercatore|spineshatter"] = { 2, 2, -1, 17 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 165 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 165 },
			["Dexory|spineshatter"] = { 2, 0, 6, 284 },
			["Isityou|spineshatter"] = { 0, 1, -8, 106 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mercatore|spineshatter"] = { 2, 2, -1, 17 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 165 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 165 },
			["Brubru|spineshatter"] = { 0, 2, -41, 649 },
			["Dexory|spineshatter"] = { 2, 0, 6, 284 },
			["Isityou|spineshatter"] = { 0, 1, -8, 106 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 13, -3, 649 },
			["Mblol|spineshatter"] = { 19, 10, -44, 1001 },
			["Lolish|spineshatter"] = { 11, 6, 78, 1206 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 1245 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 1245 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 1112 },
			["Corness|thunderstrike"] = { 6, 5, -28, 1152 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 1068 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 1065 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 1132 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 988 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 1069 },
			["Riotx|spineshatter"] = { 8, 3, -33, 988 },
			["Swob|spineshatter"] = { 5, 6, 3, 1065 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 1239 },
			["Icehell|spineshatter"] = { 9, 1, -17, 1239 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 1141 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 1101 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 1128 },
			["Öt|spineshatter"] = { 4, 1, 4, 1369 },
			["Mercatore|spineshatter"] = { 2, 2, -1, 17 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 165 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 165 },
			["Dexory|spineshatter"] = { 2, 0, 6, 284 },
			["Isityou|spineshatter"] = { 0, 2, -10, 106 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 1425 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 1434 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 1065 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 1065 },
			["Quernx|spineshatter"] = { 1, 0, 3, 1217 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 1216 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 1425 },
		},
	},
}

