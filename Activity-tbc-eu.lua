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
	built = 1797793157,
	builtText = "2026-12-20 01:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Syztem|spineshatter"] = { 10, 3, 24, 12 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 53 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Syztem|spineshatter"] = { 18, 4, 92, 12 },
			["Mblol|spineshatter"] = { 13, 1, 152, 105 },
			["Bernadotte|thunderstrike"] = { 4, 6, 4, 105 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 126 },
			["Muttii|spineshatter"] = { 3, 2, -5, 105 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 105 },
			["Desm|spineshatter"] = { 0, 4, -61, 105 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 105 },
			["Brubru|spineshatter"] = { 0, 1, -9, 105 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 53 },
			["Mercatore|spineshatter"] = { 0, 1, -4, 137 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Syztem|spineshatter"] = { 18, 4, 92, 12 },
			["Mblol|spineshatter"] = { 13, 1, 152, 105 },
			["Bernadotte|thunderstrike"] = { 4, 6, 4, 105 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 126 },
			["Muttii|spineshatter"] = { 3, 2, -5, 105 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 253 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 105 },
			["Desm|spineshatter"] = { 0, 4, -61, 105 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 105 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 285 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 285 },
			["Brubru|spineshatter"] = { 0, 1, -9, 105 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 53 },
			["Isityou|spineshatter"] = { 0, 1, -8, 226 },
			["Mercatore|spineshatter"] = { 0, 1, -4, 137 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Syztem|spineshatter"] = { 18, 4, 92, 12 },
			["Mblol|spineshatter"] = { 13, 1, 152, 105 },
			["Bernadotte|thunderstrike"] = { 4, 6, 4, 105 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 126 },
			["Muttii|spineshatter"] = { 3, 2, -5, 105 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 253 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 105 },
			["Desm|spineshatter"] = { 0, 4, -61, 105 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 105 },
			["Mercatore|spineshatter"] = { 2, 2, -1, 137 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 285 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 285 },
			["Dexory|spineshatter"] = { 2, 0, 6, 404 },
			["Brubru|spineshatter"] = { 0, 1, -9, 105 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 53 },
			["Isityou|spineshatter"] = { 0, 1, -8, 226 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 14, -12, 105 },
			["Syztem|spineshatter"] = { 18, 4, 92, 12 },
			["Mblol|spineshatter"] = { 15, 6, 156, 105 },
			["Lolish|spineshatter"] = { 11, 6, 78, 1326 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 1365 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 1365 },
			["Corness|thunderstrike"] = { 6, 5, -28, 1272 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 1188 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 1185 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 1252 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 1108 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 1189 },
			["Riotx|spineshatter"] = { 8, 3, -33, 1108 },
			["Swob|spineshatter"] = { 5, 6, 3, 1185 },
			["Bernadotte|thunderstrike"] = { 4, 6, 4, 105 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 126 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 1261 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 1359 },
			["Icehell|spineshatter"] = { 8, 0, 5, 1359 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 1221 },
			["Kugellblitz|spineshatter"] = { 5, 2, 23, 1232 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 1248 },
			["Muttii|spineshatter"] = { 3, 2, -5, 105 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 253 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 105 },
			["Desm|spineshatter"] = { 0, 4, -61, 105 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 105 },
			["Mercatore|spineshatter"] = { 2, 2, -1, 137 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 285 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 285 },
			["Dexory|spineshatter"] = { 2, 0, 6, 404 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 53 },
			["Isityou|spineshatter"] = { 0, 1, -8, 226 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 1185 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 1185 },
			["Quernx|spineshatter"] = { 1, 0, 3, 1337 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 1336 },
		},
	},
}

