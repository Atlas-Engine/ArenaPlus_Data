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
	built = 1797843557,
	builtText = "2026-12-21 03:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 22, 16, 42, 519 },
			["Daisyqt|spineshatter"] = { 22, 16, 42, 522 },
			["Orcabrina|spineshatter"] = { 20, 17, 55, 538 },
			["Sustanøn|spineshatter"] = { 20, 17, 55, 512 },
			["Sonickan|thunderstrike"] = { 5, 12, -81, 572 },
			["Пиноккио|anniversary"] = { 9, 7, -37, 648 },
			["Сократ|anniversary"] = { 9, 7, -37, 660 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 642 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 585 },
			["Primár|spineshatter"] = { 8, 2, 55, 585 },
			["Corness|thunderstrike"] = { 3, 5, -35, 683 },
			["Grimroll|thunderstrike"] = { 3, 5, -22, 602 },
			["Desm|spineshatter"] = { 6, 1, 45, 679 },
			["Mashylya|spineshatter"] = { 6, 1, 61, 678 },
			["Egirlshealer|spineshatter"] = { 2, 3, -13, 678 },
			["Gangstuh|spineshatter"] = { 2, 3, -13, 679 },
			["Mblol|spineshatter"] = { 2, 2, -14, 510 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 512 },
			["Brubru|spineshatter"] = { 0, 2, -20, 552 },
			["Koeter|spineshatter"] = { 1, 0, 8, 641 },
			["Tamár|spineshatter"] = { 1, 0, 9, 641 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 519 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 522 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 538 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 512 },
			["Mblol|spineshatter"] = { 25, 6, 197, 510 },
			["Corness|thunderstrike"] = { 14, 12, 15, 683 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 602 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 765 },
			["Dominus|spineshatter"] = { 9, 13, -33, 765 },
			["Syztem|spineshatter"] = { 18, 4, 92, 852 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 572 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 648 },
			["Сократ|anniversary"] = { 10, 8, -47, 660 },
			["Desm|spineshatter"] = { 11, 6, 9, 679 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 678 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 768 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 788 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 765 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 642 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 585 },
			["Primár|spineshatter"] = { 8, 2, 55, 585 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 827 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 678 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 679 },
			["Brubru|spineshatter"] = { 2, 4, -30, 552 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 757 },
			["Muttii|spineshatter"] = { 3, 2, -5, 945 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 1093 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 945 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 512 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 1125 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 1125 },
			["Dexory|spineshatter"] = { 2, 0, 6, 1244 },
			["Lolish|spineshatter"] = { 1, 1, 3, 765 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 893 },
			["Isityou|spineshatter"] = { 0, 1, -8, 1066 },
			["Koeter|spineshatter"] = { 1, 0, 8, 641 },
			["Tamár|spineshatter"] = { 1, 0, 9, 641 },
		},
	},
}

