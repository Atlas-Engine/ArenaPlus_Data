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
	built = 1797778757,
	builtText = "2026-12-20 09:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Dexorym|spineshatter"] = { 3, 0, 5, 45 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Dexorym|spineshatter"] = { 3, 0, 5, 45 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 45 },
			["Mercatore|spineshatter"] = { 2, 1, 3, 130 },
			["Dexory|spineshatter"] = { 2, 0, 6, 164 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Dexorym|spineshatter"] = { 3, 0, 5, 45 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 45 },
			["Mercatore|spineshatter"] = { 2, 1, 3, 130 },
			["Dexory|spineshatter"] = { 2, 0, 6, 164 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Dexorym|spineshatter"] = { 3, 0, 5, 45 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 45 },
			["Mercatore|spineshatter"] = { 2, 1, 3, 130 },
			["Brubru|spineshatter"] = { 0, 2, -41, 529 },
			["Dexory|spineshatter"] = { 2, 0, 6, 164 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 13, -3, 529 },
			["Mblol|spineshatter"] = { 19, 10, -44, 881 },
			["Lolish|spineshatter"] = { 12, 6, 86, 1086 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 1125 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 1125 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 992 },
			["Corness|thunderstrike"] = { 6, 5, -28, 1032 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 948 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 945 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 1012 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 868 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 949 },
			["Riotx|spineshatter"] = { 8, 3, -33, 868 },
			["Swob|spineshatter"] = { 5, 6, 3, 945 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 1119 },
			["Icehell|spineshatter"] = { 9, 1, -17, 1119 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 1021 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 981 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 1008 },
			["Öt|spineshatter"] = { 4, 1, 4, 1249 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 45 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 45 },
			["Mercatore|spineshatter"] = { 2, 1, 3, 130 },
			["Dexory|spineshatter"] = { 2, 0, 6, 164 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 1305 },
			["Isityou|spineshatter"] = { 0, 1, -2, 1246 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 1314 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 945 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 945 },
			["Quernx|spineshatter"] = { 1, 0, 3, 1097 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 1096 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 1305 },
		},
	},
}

