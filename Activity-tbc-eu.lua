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
	built = 1797825555,
	builtText = "2026-12-20 10:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 16, 42, 219 },
			["Daisyqt|spineshatter"] = { 22, 16, 42, 222 },
			["Orcabrina|spineshatter"] = { 20, 17, 55, 238 },
			["Sustanøn|spineshatter"] = { 20, 17, 55, 212 },
			["Sonickan|thunderstrike"] = { 5, 12, -81, 272 },
			["Пиноккио|anniversary"] = { 9, 7, -37, 348 },
			["Сократ|anniversary"] = { 9, 7, -37, 360 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 342 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 285 },
			["Primár|spineshatter"] = { 8, 2, 55, 285 },
			["Grimroll|thunderstrike"] = { 3, 5, -22, 302 },
			["Mblol|spineshatter"] = { 2, 2, -14, 210 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 212 },
			["Brubru|spineshatter"] = { 0, 2, -20, 252 },
			["Koeter|spineshatter"] = { 1, 0, 8, 341 },
			["Tamár|spineshatter"] = { 1, 0, 9, 341 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 219 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 222 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 238 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 212 },
			["Mblol|spineshatter"] = { 25, 6, 197, 210 },
			["Corness|thunderstrike"] = { 14, 12, 15, 383 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 302 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 465 },
			["Dominus|spineshatter"] = { 9, 13, -33, 465 },
			["Syztem|spineshatter"] = { 18, 4, 92, 552 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 272 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 348 },
			["Сократ|anniversary"] = { 10, 8, -47, 360 },
			["Desm|spineshatter"] = { 11, 6, 9, 379 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 378 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 468 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 488 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 465 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 342 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 285 },
			["Primár|spineshatter"] = { 8, 2, 55, 285 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 527 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 378 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 379 },
			["Brubru|spineshatter"] = { 2, 4, -30, 252 },
			["Muttii|spineshatter"] = { 3, 2, -5, 645 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 645 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 212 },
			["Mercatore|spineshatter"] = { 0, 3, -26, 457 },
			["Lolish|spineshatter"] = { 1, 1, 3, 465 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 593 },
			["Koeter|spineshatter"] = { 1, 0, 8, 341 },
			["Tamár|spineshatter"] = { 1, 0, 9, 341 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 219 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 222 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 238 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 212 },
			["Mblol|spineshatter"] = { 25, 6, 197, 210 },
			["Corness|thunderstrike"] = { 14, 12, 15, 383 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 302 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 465 },
			["Dominus|spineshatter"] = { 9, 13, -33, 465 },
			["Syztem|spineshatter"] = { 18, 4, 92, 552 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 272 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 348 },
			["Сократ|anniversary"] = { 10, 8, -47, 360 },
			["Desm|spineshatter"] = { 11, 6, 9, 379 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 378 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 468 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 488 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 465 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 342 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 285 },
			["Primár|spineshatter"] = { 8, 2, 55, 285 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 527 },
			["Brubru|spineshatter"] = { 2, 6, -71, 252 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 378 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 379 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 457 },
			["Muttii|spineshatter"] = { 3, 2, -5, 645 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 793 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 645 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 212 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 825 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 825 },
			["Dexory|spineshatter"] = { 2, 0, 6, 944 },
			["Lolish|spineshatter"] = { 1, 1, 3, 465 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 593 },
			["Isityou|spineshatter"] = { 0, 1, -8, 766 },
			["Koeter|spineshatter"] = { 1, 0, 8, 341 },
			["Tamár|spineshatter"] = { 1, 0, 9, 341 },
		},
	},
}

