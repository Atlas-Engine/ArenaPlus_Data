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
	built = 1797821959,
	builtText = "2026-12-20 09:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 5, 5, 22, 178 },
			["Sustanøn|spineshatter"] = { 5, 5, 22, 152 },
			["Clivv|spineshatter"] = { 7, 2, 43, 159 },
			["Daisyqt|spineshatter"] = { 7, 2, 43, 162 },
			["Mblol|spineshatter"] = { 2, 2, -14, 150 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 152 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 16, 42, 159 },
			["Daisyqt|spineshatter"] = { 22, 16, 42, 162 },
			["Orcabrina|spineshatter"] = { 20, 17, 55, 178 },
			["Sustanøn|spineshatter"] = { 20, 17, 55, 152 },
			["Sonickan|thunderstrike"] = { 5, 12, -81, 212 },
			["Пиноккио|anniversary"] = { 9, 7, -37, 288 },
			["Сократ|anniversary"] = { 9, 7, -37, 300 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 282 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 225 },
			["Primár|spineshatter"] = { 8, 2, 55, 225 },
			["Corness|thunderstrike"] = { 3, 5, -35, 324 },
			["Grimroll|thunderstrike"] = { 3, 5, -22, 242 },
			["Desm|spineshatter"] = { 6, 1, 45, 319 },
			["Mashylya|spineshatter"] = { 6, 1, 61, 318 },
			["Egirlshealer|spineshatter"] = { 2, 3, -13, 318 },
			["Gangstuh|spineshatter"] = { 2, 3, -13, 319 },
			["Mblol|spineshatter"] = { 2, 2, -14, 150 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 152 },
			["Brubru|spineshatter"] = { 0, 2, -20, 192 },
			["Koeter|spineshatter"] = { 1, 0, 8, 281 },
			["Tamár|spineshatter"] = { 1, 0, 9, 281 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 159 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 162 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 178 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 152 },
			["Mblol|spineshatter"] = { 25, 6, 197, 150 },
			["Corness|thunderstrike"] = { 14, 12, 15, 324 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 242 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 405 },
			["Dominus|spineshatter"] = { 9, 13, -33, 405 },
			["Syztem|spineshatter"] = { 18, 4, 92, 492 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 212 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 288 },
			["Сократ|anniversary"] = { 10, 8, -47, 300 },
			["Desm|spineshatter"] = { 11, 6, 9, 319 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 318 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 408 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 428 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 405 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 282 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 225 },
			["Primár|spineshatter"] = { 8, 2, 55, 225 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 467 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 318 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 319 },
			["Brubru|spineshatter"] = { 2, 4, -30, 192 },
			["Muttii|spineshatter"] = { 3, 2, -5, 585 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 585 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 152 },
			["Mercatore|spineshatter"] = { 0, 3, -26, 397 },
			["Lolish|spineshatter"] = { 1, 1, 3, 405 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 533 },
			["Isityou|spineshatter"] = { 0, 1, -8, 706 },
			["Koeter|spineshatter"] = { 1, 0, 8, 281 },
			["Tamár|spineshatter"] = { 1, 0, 9, 281 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 159 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 162 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 178 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 152 },
			["Mblol|spineshatter"] = { 25, 6, 197, 150 },
			["Corness|thunderstrike"] = { 14, 12, 15, 324 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 242 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 405 },
			["Dominus|spineshatter"] = { 9, 13, -33, 405 },
			["Syztem|spineshatter"] = { 18, 4, 92, 492 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 212 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 288 },
			["Сократ|anniversary"] = { 10, 8, -47, 300 },
			["Desm|spineshatter"] = { 11, 6, 9, 319 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 318 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 408 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 428 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 405 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 282 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 225 },
			["Primár|spineshatter"] = { 8, 2, 55, 225 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 467 },
			["Brubru|spineshatter"] = { 2, 6, -71, 192 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 318 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 319 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 397 },
			["Muttii|spineshatter"] = { 3, 2, -5, 585 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 733 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 585 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 152 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 765 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 765 },
			["Dexory|spineshatter"] = { 2, 0, 6, 884 },
			["Lolish|spineshatter"] = { 1, 1, 3, 405 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 533 },
			["Isityou|spineshatter"] = { 0, 1, -8, 706 },
			["Koeter|spineshatter"] = { 1, 0, 8, 281 },
			["Tamár|spineshatter"] = { 1, 0, 9, 281 },
		},
	},
}

