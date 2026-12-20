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
	built = 1797789559,
	builtText = "2026-12-20 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, 152, 45 },
			["Bernadotte|thunderstrike"] = { 4, 6, 4, 45 },
			["Syztem|spineshatter"] = { 8, 1, 68, 45 },
			["Muttii|spineshatter"] = { 3, 2, -5, 45 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 45 },
			["Desm|spineshatter"] = { 0, 4, -61, 45 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 45 },
			["Brubru|spineshatter"] = { 0, 1, -9, 45 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, 152, 45 },
			["Bernadotte|thunderstrike"] = { 4, 6, 4, 45 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 66 },
			["Syztem|spineshatter"] = { 8, 1, 68, 45 },
			["Muttii|spineshatter"] = { 3, 2, -5, 45 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 45 },
			["Desm|spineshatter"] = { 0, 4, -61, 45 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 45 },
			["Brubru|spineshatter"] = { 0, 1, -9, 45 },
			["Isityou|spineshatter"] = { 0, 1, -8, 166 },
			["Mercatore|spineshatter"] = { 0, 1, -4, 77 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, 152, 45 },
			["Bernadotte|thunderstrike"] = { 4, 6, 4, 45 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 66 },
			["Syztem|spineshatter"] = { 8, 1, 68, 45 },
			["Muttii|spineshatter"] = { 3, 2, -5, 45 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 193 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 45 },
			["Desm|spineshatter"] = { 0, 4, -61, 45 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 45 },
			["Mercatore|spineshatter"] = { 2, 2, -1, 77 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 225 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 225 },
			["Dexory|spineshatter"] = { 2, 0, 6, 344 },
			["Brubru|spineshatter"] = { 0, 1, -9, 45 },
			["Isityou|spineshatter"] = { 0, 1, -8, 166 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Mblol|spineshatter"] = { 13, 1, 152, 45 },
			["Bernadotte|thunderstrike"] = { 4, 6, 4, 45 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 66 },
			["Syztem|spineshatter"] = { 8, 1, 68, 45 },
			["Muttii|spineshatter"] = { 3, 2, -5, 45 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 193 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 45 },
			["Desm|spineshatter"] = { 0, 4, -61, 45 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 45 },
			["Mercatore|spineshatter"] = { 2, 2, -1, 77 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 225 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 225 },
			["Brubru|spineshatter"] = { 0, 2, -29, 45 },
			["Dexory|spineshatter"] = { 2, 0, 6, 344 },
			["Isityou|spineshatter"] = { 0, 1, -8, 166 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Brubru|spineshatter"] = { 19, 14, -12, 45 },
			["Mblol|spineshatter"] = { 15, 6, 156, 45 },
			["Lolish|spineshatter"] = { 11, 6, 78, 1266 },
			["Ggnextdisc|spineshatter"] = { 8, 8, -33, 1305 },
			["Milevabog|spineshatter"] = { 8, 8, 1, 1305 },
			["Kugellblitz|spineshatter"] = { 9, 4, 10, 1172 },
			["Corness|thunderstrike"] = { 6, 5, -28, 1212 },
			["Davedosx|spineshatter"] = { 6, 5, -22, 1128 },
			["Elmiclo|spineshatter"] = { 5, 6, 3, 1125 },
			["Grimroll|thunderstrike"] = { 6, 5, 13, 1192 },
			["Iggysmalls|spineshatter"] = { 8, 3, -33, 1048 },
			["Milkywetspot|spineshatter"] = { 6, 5, -11, 1129 },
			["Riotx|spineshatter"] = { 8, 3, -33, 1048 },
			["Swob|spineshatter"] = { 5, 6, 3, 1125 },
			["Bernadotte|thunderstrike"] = { 4, 6, 4, 45 },
			["Monstertilin|thunderstrike"] = { 4, 6, 2, 66 },
			["Icehell|spineshatter"] = { 9, 0, 5, 1299 },
			["Syztem|spineshatter"] = { 8, 1, 68, 45 },
			["Zizzap|spineshatter"] = { 6, 3, -13, 1201 },
			["Elizondax|spineshatter"] = { 8, 0, 5, 1299 },
			["Anhedønia|spineshatter"] = { 4, 3, -27, 1161 },
			["Neurodrive|spineshatter"] = { 5, 2, 34, 1188 },
			["Muttii|spineshatter"] = { 3, 2, -5, 45 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 193 },
			["Öt|spineshatter"] = { 4, 1, 4, 1429 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 45 },
			["Desm|spineshatter"] = { 0, 4, -61, 45 },
			["Mashylya|spineshatter"] = { 0, 4, -47, 45 },
			["Mercatore|spineshatter"] = { 2, 2, -1, 77 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 225 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 225 },
			["Dexory|spineshatter"] = { 2, 0, 6, 344 },
			["Isityou|spineshatter"] = { 0, 2, -10, 166 },
			["Nuclearpøwer|spineshatter"] = { 0, 1, -14, 1125 },
			["Ouietnon|spineshatter"] = { 0, 1, -13, 1125 },
			["Quernx|spineshatter"] = { 1, 0, 3, 1277 },
			["Stupidänimal|spineshatter"] = { 1, 0, 3, 1276 },
		},
	},
}

