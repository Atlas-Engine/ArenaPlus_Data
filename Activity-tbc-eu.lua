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
	built = 1797735556,
	builtText = "2026-12-19 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Iggysmalls|spineshatter"] = { 5, 2, -34, 148 },
			["Mblol|spineshatter"] = { 2, 5, 4, 161 },
			["Riotx|spineshatter"] = { 1, 1, -20, 148 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 10, 7, 5, 225 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 228 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 225 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 148 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 229 },
			["Riotx|spineshatter"] = { 8, 3, -33, 148 },
			["Swob|spineshatter"] = { 5, 6, 3, 225 },
			["Corness|thunderstrike"] = { 5, 5, -33, 312 },
			["Grimroll|thunderstrike"] = { 5, 5, 5, 292 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 301 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 261 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 272 },
			["Mblol|spineshatter"] = { 2, 5, 4, 161 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 288 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 225 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 11, 38, 225 },
			["Mblol|spineshatter"] = { 19, 10, -44, 161 },
			["Lolish|spineshatter"] = { 12, 6, 86, 366 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 405 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 405 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 272 },
			["Corness|thunderstrike"] = { 6, 5, -28, 312 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 228 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 225 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 292 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 148 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 229 },
			["Riotx|spineshatter"] = { 8, 3, -33, 148 },
			["Swob|spineshatter"] = { 5, 6, 3, 225 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 399 },
			["Icehell|spineshatter"] = { 9, 1, -17, 399 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 301 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 261 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 288 },
			["Öt|spineshatter"] = { 4, 1, 4, 529 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 585 },
			["Isityou|spineshatter"] = { 0, 1, -2, 526 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 594 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 225 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 225 },
			["Quernx|spineshatter"] = { 1, 0, 3, 377 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 376 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 21, 10, -35, 161 },
			["Brubru|spineshatter"] = { 19, 11, 38, 225 },
			["Lolish|spineshatter"] = { 12, 6, 86, 366 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 405 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 405 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 272 },
			["Öt|spineshatter"] = { 9, 3, -11, 529 },
			["Corness|thunderstrike"] = { 6, 5, -28, 312 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 228 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 225 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 292 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 148 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 229 },
			["Riotx|spineshatter"] = { 8, 3, -33, 148 },
			["Swob|spineshatter"] = { 5, 6, 3, 225 },
			["Elizondax|spineshatter"] = { 9, 1, -17, 399 },
			["Icehell|spineshatter"] = { 9, 1, -17, 399 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 301 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 261 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 288 },
			["Aûruss|spineshatter"] = { 1, 0, 8, 884 },
			["Ghossupipper|spineshatter"] = { 1, 0, 3, 585 },
			["Isityou|spineshatter"] = { 0, 1, -2, 526 },
			["Jaanks|spineshatter"] = { 1, 0, 10, 884 },
			["Nosoxx|thunderstrike"] = { 1, 0, 22, 594 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 225 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 225 },
			["Quernx|spineshatter"] = { 1, 0, 3, 377 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 376 },
			["Tchiin|thunderstrike"] = { 1, 0, 21, 585 },
		},
	},
}

