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
	built = 1797775162,
	builtText = "2026-12-20 08:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mercatore|spineshatter"] = { 2, 1, 3, 70 },
			["Dexory|spineshatter"] = { 2, 0, 6, 104 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mercatore|spineshatter"] = { 2, 1, 3, 70 },
			["Dexory|spineshatter"] = { 2, 0, 6, 104 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mercatore|spineshatter"] = { 2, 1, 3, 70 },
			["Brubru|spineshatter"] = { 0, 2, -41, 469 },
			["Dexory|spineshatter"] = { 2, 0, 6, 104 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 13, -3, 469 },
			["Mblol|spineshatter"] = { 21, 10, -35, 821 },
			["Lolish|spineshatter"] = { 12, 6, 86, 1026 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 1065 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 1065 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 932 },
			["Öt|spineshatter"] = { 9, 3, -11, 1189 },
			["Corness|thunderstrike"] = { 6, 5, -28, 972 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 889 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 885 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 952 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 808 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 889 },
			["Riotx|spineshatter"] = { 8, 3, -33, 808 },
			["Swob|spineshatter"] = { 5, 6, 3, 885 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 1059 },
			["Icehell|spineshatter"] = { 9, 1, -17, 1059 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 961 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 921 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 948 },
			["Mercatore|spineshatter"] = { 2, 1, 3, 70 },
			["Dexory|spineshatter"] = { 2, 0, 6, 104 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 1245 },
			["Isityou|spineshatter"] = { 0, 1, -2, 1187 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 1254 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 885 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 885 },
			["Quernx|spineshatter"] = { 1, 0, 3, 1037 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 1036 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 1245 },
		},
	},
}

