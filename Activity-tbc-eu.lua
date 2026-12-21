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
	built = 1797814761,
	builtText = "2026-12-20 07:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 5, 5, 22, 58 },
			["Sustanøn|spineshatter"] = { 5, 5, 22, 33 },
			["Clivv|spineshatter"] = { 7, 2, 43, 39 },
			["Daisyqt|spineshatter"] = { 7, 2, 43, 42 },
			["Mblol|spineshatter"] = { 2, 2, -14, 30 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 32 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 16, 42, 39 },
			["Daisyqt|spineshatter"] = { 22, 16, 42, 42 },
			["Orcabrina|spineshatter"] = { 20, 17, 55, 58 },
			["Sustanøn|spineshatter"] = { 20, 17, 55, 33 },
			["Sonickan|thunderstrike"] = { 5, 12, -81, 92 },
			["Пиноккио|anniversary"] = { 9, 7, -37, 168 },
			["Сократ|anniversary"] = { 9, 7, -37, 180 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 162 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 105 },
			["Primár|spineshatter"] = { 8, 2, 55, 105 },
			["Grimroll|thunderstrike"] = { 3, 5, -22, 122 },
			["Mblol|spineshatter"] = { 2, 2, -14, 30 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 32 },
			["Brubru|spineshatter"] = { 0, 2, -20, 72 },
			["Koeter|spineshatter"] = { 1, 0, 8, 161 },
			["Tamár|spineshatter"] = { 1, 0, 9, 161 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 39 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 42 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 58 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 33 },
			["Corness|thunderstrike"] = { 14, 12, 15, 204 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 122 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 285 },
			["Dominus|spineshatter"] = { 9, 13, -33, 285 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 92 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 168 },
			["Сократ|anniversary"] = { 10, 8, -47, 180 },
			["Mblol|spineshatter"] = { 12, 5, 45, 30 },
			["Desm|spineshatter"] = { 11, 2, 70, 199 },
			["Mashylya|spineshatter"] = { 11, 2, 103, 198 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 288 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 162 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 105 },
			["Primár|spineshatter"] = { 8, 2, 55, 105 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 347 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 198 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 199 },
			["Brubru|spineshatter"] = { 2, 3, -21, 72 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 32 },
			["Bernadotte|thunderstrike"] = { 2, 0, 23, 308 },
			["Lolish|spineshatter"] = { 1, 1, 3, 285 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 277 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 285 },
			["Koeter|spineshatter"] = { 1, 0, 8, 161 },
			["Tamár|spineshatter"] = { 1, 0, 9, 161 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 39 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 42 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 58 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 33 },
			["Mblol|spineshatter"] = { 25, 6, 197, 30 },
			["Corness|thunderstrike"] = { 14, 12, 15, 204 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 122 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 285 },
			["Dominus|spineshatter"] = { 9, 13, -33, 285 },
			["Syztem|spineshatter"] = { 18, 4, 92, 372 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 92 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 168 },
			["Сократ|anniversary"] = { 10, 8, -47, 180 },
			["Desm|spineshatter"] = { 11, 6, 9, 199 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 198 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 288 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 308 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 285 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 162 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 105 },
			["Primár|spineshatter"] = { 8, 2, 55, 105 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 347 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 198 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 199 },
			["Brubru|spineshatter"] = { 2, 4, -30, 72 },
			["Muttii|spineshatter"] = { 3, 2, -5, 465 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 613 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 465 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 32 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 645 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 645 },
			["Mercatore|spineshatter"] = { 0, 3, -26, 277 },
			["Lolish|spineshatter"] = { 1, 1, 3, 285 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 413 },
			["Isityou|spineshatter"] = { 0, 1, -8, 586 },
			["Koeter|spineshatter"] = { 1, 0, 8, 161 },
			["Tamár|spineshatter"] = { 1, 0, 9, 161 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 39 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 42 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 58 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 33 },
			["Mblol|spineshatter"] = { 25, 6, 197, 30 },
			["Corness|thunderstrike"] = { 14, 12, 15, 204 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 122 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 285 },
			["Dominus|spineshatter"] = { 9, 13, -33, 285 },
			["Syztem|spineshatter"] = { 18, 4, 92, 372 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 92 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 168 },
			["Сократ|anniversary"] = { 10, 8, -47, 180 },
			["Desm|spineshatter"] = { 11, 6, 9, 199 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 198 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 288 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 308 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 285 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 162 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 105 },
			["Primár|spineshatter"] = { 8, 2, 55, 105 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 347 },
			["Brubru|spineshatter"] = { 2, 6, -71, 72 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 198 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 199 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 277 },
			["Muttii|spineshatter"] = { 3, 2, -5, 465 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 613 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 465 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 32 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 645 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 645 },
			["Dexory|spineshatter"] = { 2, 0, 6, 764 },
			["Lolish|spineshatter"] = { 1, 1, 3, 285 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 413 },
			["Isityou|spineshatter"] = { 0, 1, -8, 586 },
			["Koeter|spineshatter"] = { 1, 0, 8, 161 },
			["Tamár|spineshatter"] = { 1, 0, 9, 161 },
		},
	},
}

