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
	built = 1797724762,
	builtText = "2026-12-19 06:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 10, 7, 5, 45 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 49 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 45 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 49 },
			["Swob|spineshatter"] = { 5, 6, 3, 45 },
			["Iggysmalls|spineshatter"] = { 3, 1, 1, 45 },
			["Riotx|spineshatter"] = { 3, 1, 1, 45 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 45 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 10, 7, 5, 45 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 49 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 45 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 49 },
			["Swob|spineshatter"] = { 5, 6, 3, 45 },
			["Corness|thunderstrike"] = { 5, 5, -33, 132 },
			["Grimroll|thunderstrike"] = { 5, 5, 5, 112 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 121 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 81 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 92 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 108 },
			["Iggysmalls|spineshatter"] = { 3, 1, 1, 45 },
			["Riotx|spineshatter"] = { 3, 1, 1, 45 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 45 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 45 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 11, 38, 45 },
			["Lolish|spineshatter"] = { 11, 6, 78, 186 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 225 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 225 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 92 },
			["Corness|thunderstrike"] = { 6, 5, -28, 132 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 49 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 45 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 112 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 49 },
			["Swob|spineshatter"] = { 5, 6, 3, 45 },
			["Icehell|spineshatter"] = { 9, 0, 5, 219 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 121 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 219 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 81 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 108 },
			["Öt|spineshatter"] = { 4, 1, 4, 349 },
			["Iggysmalls|spineshatter"] = { 3, 1, 1, 45 },
			["Riotx|spineshatter"] = { 3, 1, 1, 45 },
			["Isityou|spineshatter"] = { 0, 1, -2, 347 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 45 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 45 },
			["Quernx|spineshatter"] = { 1, 0, 3, 197 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 196 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 11, 38, 45 },
			["Mblol|spineshatter"] = { 19, 5, -39, 405 },
			["Lolish|spineshatter"] = { 12, 6, 86, 186 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 225 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 225 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 92 },
			["Öt|spineshatter"] = { 9, 3, -11, 349 },
			["Corness|thunderstrike"] = { 6, 5, -28, 132 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 49 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 45 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 112 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 49 },
			["Swob|spineshatter"] = { 5, 6, 3, 45 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 219 },
			["Icehell|spineshatter"] = { 9, 1, -17, 219 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 121 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 81 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 108 },
			["Iggysmalls|spineshatter"] = { 3, 1, 1, 45 },
			["Riotx|spineshatter"] = { 3, 1, 1, 45 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 704 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 405 },
			["Isityou|spineshatter"] = { 0, 1, -2, 347 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 704 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 414 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 45 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 45 },
			["Quernx|spineshatter"] = { 1, 0, 3, 197 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 196 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 405 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 28, 12, 70, 45 },
			["Mblol|spineshatter"] = { 19, 5, -39, 405 },
			["Lolish|spineshatter"] = { 12, 6, 86, 186 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 225 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 225 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 92 },
			["Öt|spineshatter"] = { 9, 3, -11, 349 },
			["Corness|thunderstrike"] = { 6, 5, -28, 132 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 49 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 45 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 112 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 49 },
			["Swob|spineshatter"] = { 5, 6, 3, 45 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 219 },
			["Icehell|spineshatter"] = { 9, 1, -17, 219 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 121 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 81 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 108 },
			["Iggysmalls|spineshatter"] = { 3, 1, 1, 45 },
			["Riotx|spineshatter"] = { 3, 1, 1, 45 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 704 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 405 },
			["Isityou|spineshatter"] = { 0, 1, -2, 347 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 704 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 414 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 45 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 45 },
			["Quernx|spineshatter"] = { 1, 0, 3, 197 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 196 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 405 },
		},
	},
}

