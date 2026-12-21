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
	built = 1797818358,
	builtText = "2026-12-20 08:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 16, 42, 99 },
			["Daisyqt|spineshatter"] = { 22, 16, 42, 102 },
			["Orcabrina|spineshatter"] = { 20, 17, 55, 118 },
			["Sustanøn|spineshatter"] = { 20, 17, 55, 92 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 165 },
			["Primár|spineshatter"] = { 8, 2, 55, 165 },
			["Sonickan|thunderstrike"] = { 1, 6, -43, 152 },
			["Mblol|spineshatter"] = { 2, 2, -14, 90 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 92 },
			["Brubru|spineshatter"] = { 0, 2, -20, 132 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 99 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 102 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 118 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 92 },
			["Corness|thunderstrike"] = { 14, 12, 15, 263 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 182 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 345 },
			["Dominus|spineshatter"] = { 9, 13, -33, 345 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 152 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 228 },
			["Сократ|anniversary"] = { 10, 8, -47, 240 },
			["Desm|spineshatter"] = { 11, 2, 70, 259 },
			["Mashylya|spineshatter"] = { 11, 2, 103, 258 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 348 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 222 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 165 },
			["Primár|spineshatter"] = { 8, 2, 55, 165 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 258 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 259 },
			["Mblol|spineshatter"] = { 2, 2, -14, 90 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 92 },
			["Brubru|spineshatter"] = { 0, 2, -20, 132 },
			["Lolish|spineshatter"] = { 1, 1, 3, 345 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 337 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 345 },
			["Koeter|spineshatter"] = { 1, 0, 8, 221 },
			["Tamár|spineshatter"] = { 1, 0, 9, 221 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 99 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 102 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 118 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 92 },
			["Mblol|spineshatter"] = { 25, 6, 197, 90 },
			["Corness|thunderstrike"] = { 14, 12, 15, 263 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 182 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 345 },
			["Dominus|spineshatter"] = { 9, 13, -33, 345 },
			["Syztem|spineshatter"] = { 18, 4, 92, 432 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 152 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 228 },
			["Сократ|anniversary"] = { 10, 8, -47, 240 },
			["Desm|spineshatter"] = { 11, 6, 9, 259 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 258 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 348 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 368 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 345 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 222 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 165 },
			["Primár|spineshatter"] = { 8, 2, 55, 165 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 407 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 258 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 259 },
			["Brubru|spineshatter"] = { 2, 4, -30, 132 },
			["Muttii|spineshatter"] = { 3, 2, -5, 525 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 673 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 525 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 92 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 705 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 705 },
			["Mercatore|spineshatter"] = { 0, 3, -26, 337 },
			["Lolish|spineshatter"] = { 1, 1, 3, 345 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 473 },
			["Isityou|spineshatter"] = { 0, 1, -8, 646 },
			["Koeter|spineshatter"] = { 1, 0, 8, 221 },
			["Tamár|spineshatter"] = { 1, 0, 9, 221 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 99 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 102 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 118 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 92 },
			["Mblol|spineshatter"] = { 25, 6, 197, 90 },
			["Corness|thunderstrike"] = { 14, 12, 15, 263 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 182 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 345 },
			["Dominus|spineshatter"] = { 9, 13, -33, 345 },
			["Syztem|spineshatter"] = { 18, 4, 92, 432 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 152 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 228 },
			["Сократ|anniversary"] = { 10, 8, -47, 240 },
			["Desm|spineshatter"] = { 11, 6, 9, 259 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 258 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 348 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 368 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 345 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 222 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 165 },
			["Primár|spineshatter"] = { 8, 2, 55, 165 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 407 },
			["Brubru|spineshatter"] = { 2, 6, -71, 132 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 258 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 259 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 337 },
			["Muttii|spineshatter"] = { 3, 2, -5, 525 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 673 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 525 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 92 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 705 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 705 },
			["Dexory|spineshatter"] = { 2, 0, 6, 824 },
			["Lolish|spineshatter"] = { 1, 1, 3, 345 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 473 },
			["Isityou|spineshatter"] = { 0, 1, -8, 646 },
			["Koeter|spineshatter"] = { 1, 0, 8, 221 },
			["Tamár|spineshatter"] = { 1, 0, 9, 221 },
		},
	},
}

