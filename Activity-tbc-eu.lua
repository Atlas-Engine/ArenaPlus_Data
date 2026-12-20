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
	built = 1797728362,
	builtText = "2026-12-19 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 5, 2, -34, 28 },
			["Mblol|spineshatter"] = { 2, 5, 4, 41 },
			["Riotx|spineshatter"] = { 1, 1, -20, 28 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 10, 7, 5, 105 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 109 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 105 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 28 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 109 },
			["Riotx|spineshatter"] = { 8, 3, -33, 28 },
			["Swob|spineshatter"] = { 5, 6, 3, 105 },
			["Grimroll|thunderstrike"] = { 5, 5, 5, 172 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 141 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 152 },
			["Mblol|spineshatter"] = { 2, 5, 4, 41 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 168 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 105 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 105 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 11, 38, 105 },
			["Lolish|spineshatter"] = { 11, 6, 78, 246 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 285 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 285 },
			["Corness|thunderstrike"] = { 6, 5, -28, 192 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 109 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 105 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 172 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 28 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 109 },
			["Riotx|spineshatter"] = { 8, 3, -33, 28 },
			["Swob|spineshatter"] = { 5, 6, 3, 105 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 181 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 279 },
			["Icehell|spineshatter"] = { 8, 0, 5, 279 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 141 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 152 },
			["Mblol|spineshatter"] = { 2, 5, 4, 41 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 168 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 105 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 105 },
			["Quernx|spineshatter"] = { 1, 0, 3, 257 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 256 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 10, -35, 41 },
			["Brubru|spineshatter"] = { 19, 11, 38, 105 },
			["Lolish|spineshatter"] = { 12, 6, 86, 246 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 285 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 285 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 152 },
			["Öt|spineshatter"] = { 9, 3, -11, 409 },
			["Corness|thunderstrike"] = { 6, 5, -28, 192 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 109 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 105 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 172 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 28 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 109 },
			["Riotx|spineshatter"] = { 8, 3, -33, 28 },
			["Swob|spineshatter"] = { 5, 6, 3, 105 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 279 },
			["Icehell|spineshatter"] = { 9, 1, -17, 279 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 181 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 141 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 168 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 465 },
			["Isityou|spineshatter"] = { 0, 1, -2, 407 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 474 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 105 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 105 },
			["Quernx|spineshatter"] = { 1, 0, 3, 257 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 256 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 465 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 28, 12, 70, 105 },
			["Mblol|spineshatter"] = { 21, 10, -35, 41 },
			["Lolish|spineshatter"] = { 12, 6, 86, 246 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 285 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 285 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 152 },
			["Öt|spineshatter"] = { 9, 3, -11, 409 },
			["Corness|thunderstrike"] = { 6, 5, -28, 192 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 109 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 105 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 172 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 28 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 109 },
			["Riotx|spineshatter"] = { 8, 3, -33, 28 },
			["Swob|spineshatter"] = { 5, 6, 3, 105 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 279 },
			["Icehell|spineshatter"] = { 9, 1, -17, 279 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 181 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 141 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 168 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 764 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 465 },
			["Isityou|spineshatter"] = { 0, 1, -2, 407 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 764 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 474 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 105 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 105 },
			["Quernx|spineshatter"] = { 1, 0, 3, 257 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 256 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 465 },
		},
	},
}

