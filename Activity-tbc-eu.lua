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
	built = 1797796761,
	builtText = "2026-12-20 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 10, 3, 59, 54 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 47 },
			["Bernadotte|thunderstrike"] = { 1, 0, 10, 28 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 23, 4, 211, 54 },
			["Syztem|spineshatter"] = { 18, 4, 92, 72 },
			["Bernadotte|thunderstrike"] = { 5, 6, 14, 28 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 47 },
			["Muttii|spineshatter"] = { 3, 2, -5, 165 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 165 },
			["Desm|spineshatter"] = { 0, 4, -61, 165 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 165 },
			["Brubru|spineshatter"] = { 0, 1, -9, 165 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 113 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 23, 4, 211, 54 },
			["Syztem|spineshatter"] = { 18, 4, 92, 72 },
			["Bernadotte|thunderstrike"] = { 5, 6, 14, 28 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 186 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 47 },
			["Muttii|spineshatter"] = { 3, 2, -5, 165 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 313 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 165 },
			["Desm|spineshatter"] = { 0, 4, -61, 165 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 165 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 345 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 345 },
			["Brubru|spineshatter"] = { 0, 1, -9, 165 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 113 },
			["Isityou|spineshatter"] = { 0, 1, -8, 286 },
			["Mercatore|spineshatter"] = { 0, 1, -4, 197 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 23, 4, 211, 54 },
			["Syztem|spineshatter"] = { 18, 4, 92, 72 },
			["Bernadotte|thunderstrike"] = { 5, 6, 14, 28 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 186 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 47 },
			["Muttii|spineshatter"] = { 3, 2, -5, 165 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 313 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 165 },
			["Desm|spineshatter"] = { 0, 4, -61, 165 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 165 },
			["Mercatore|spineshatter"] = { 2, 2, -1, 197 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 345 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 345 },
			["Dexory|spineshatter"] = { 2, 0, 6, 464 },
			["Brubru|spineshatter"] = { 0, 1, -9, 165 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 113 },
			["Isityou|spineshatter"] = { 0, 1, -8, 286 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 25, 9, 215, 54 },
			["Brubru|spineshatter"] = { 19, 14, -12, 165 },
			["Syztem|spineshatter"] = { 18, 4, 92, 72 },
			["Lolish|spineshatter"] = { 11, 6, 78, 1386 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 1425 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 1425 },
			["Bernadotte|thunderstrike"] = { 5, 6, 14, 28 },
			["Corness|thunderstrike"] = { 6, 5, -28, 1332 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 1248 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 1245 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 1312 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 1168 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 1249 },
			["Riotx|spineshatter"] = { 8, 3, -33, 1168 },
			["Swob|spineshatter"] = { 5, 6, 3, 1245 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 186 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 47 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 1321 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 1419 },
			["Icehell|spineshatter"] = { 8, 0, 5, 1419 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 1281 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 1292 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 1308 },
			["Muttii|spineshatter"] = { 3, 2, -5, 165 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 313 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 165 },
			["Desm|spineshatter"] = { 0, 4, -61, 165 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 165 },
			["Mercatore|spineshatter"] = { 2, 2, -1, 197 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 345 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 345 },
			["Dexory|spineshatter"] = { 2, 0, 6, 464 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 113 },
			["Isityou|spineshatter"] = { 0, 1, -8, 286 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 1245 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 1245 },
			["Quernx|spineshatter"] = { 1, 0, 3, 1397 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 1396 },
		},
	},
}

