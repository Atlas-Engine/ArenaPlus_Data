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
	built = 1797832760,
	builtText = "2026-12-21 12:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 5, 5, 22, 358 },
			["Sustanøn|spineshatter"] = { 5, 5, 22, 332 },
			["Clivv|spineshatter"] = { 7, 2, 43, 339 },
			["Daisyqt|spineshatter"] = { 7, 2, 43, 342 },
			["Mblol|spineshatter"] = { 2, 2, -14, 330 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 332 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 339 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 342 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 358 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 332 },
			["Corness|thunderstrike"] = { 14, 12, 15, 504 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 422 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 585 },
			["Dominus|spineshatter"] = { 9, 13, -33, 585 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 392 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 468 },
			["Сократ|anniversary"] = { 10, 8, -47, 480 },
			["Mblol|spineshatter"] = { 12, 5, 45, 330 },
			["Desm|spineshatter"] = { 11, 2, 70, 499 },
			["Mashylya|spineshatter"] = { 11, 2, 103, 498 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 588 },
			["Syztem|spineshatter"] = { 10, 3, 24, 672 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 462 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 405 },
			["Primár|spineshatter"] = { 8, 2, 55, 405 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 647 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 498 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 499 },
			["Brubru|spineshatter"] = { 2, 3, -21, 372 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 332 },
			["Bernadotte|thunderstrike"] = { 2, 0, 23, 608 },
			["Lolish|spineshatter"] = { 1, 1, 3, 585 },
			["Mercatore|spineshatter"] = { 0, 2, -22, 577 },
			["Monstertilin|thunderstrike"] = { 2, 0, 22, 585 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 713 },
			["Koeter|spineshatter"] = { 1, 0, 8, 461 },
			["Tamár|spineshatter"] = { 1, 0, 9, 461 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 339 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 342 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 358 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 332 },
			["Mblol|spineshatter"] = { 25, 6, 197, 330 },
			["Corness|thunderstrike"] = { 14, 12, 15, 504 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 422 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 585 },
			["Dominus|spineshatter"] = { 9, 13, -33, 585 },
			["Syztem|spineshatter"] = { 18, 4, 92, 672 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 392 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 468 },
			["Сократ|anniversary"] = { 10, 8, -47, 480 },
			["Desm|spineshatter"] = { 11, 6, 9, 499 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 498 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 588 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 608 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 585 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 462 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 405 },
			["Primár|spineshatter"] = { 8, 2, 55, 405 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 647 },
			["Brubru|spineshatter"] = { 2, 5, -50, 372 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 498 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 499 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 577 },
			["Muttii|spineshatter"] = { 3, 2, -5, 765 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 913 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 765 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 332 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 945 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 945 },
			["Dexory|spineshatter"] = { 2, 0, 6, 1064 },
			["Lolish|spineshatter"] = { 1, 1, 3, 585 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 713 },
			["Isityou|spineshatter"] = { 0, 1, -8, 886 },
			["Koeter|spineshatter"] = { 1, 0, 8, 461 },
			["Tamár|spineshatter"] = { 1, 0, 9, 461 },
		},
	},
}

