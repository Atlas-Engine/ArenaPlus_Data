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
	built = 1797854358,
	builtText = "2026-12-21 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 5, 5, 22, 718 },
			["Sustanøn|spineshatter"] = { 5, 5, 22, 692 },
			["Clivv|spineshatter"] = { 7, 2, 43, 699 },
			["Daisyqt|spineshatter"] = { 7, 2, 43, 702 },
			["Mblol|spineshatter"] = { 2, 2, -14, 690 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 692 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Clivv|spineshatter"] = { 31, 27, 0, 699 },
			["Daisyqt|spineshatter"] = { 31, 27, 0, 702 },
			["Orcabrina|spineshatter"] = { 27, 24, 32, 718 },
			["Sustanøn|spineshatter"] = { 27, 24, 32, 692 },
			["Mblol|spineshatter"] = { 25, 6, 197, 690 },
			["Corness|thunderstrike"] = { 14, 12, 15, 863 },
			["Grimroll|thunderstrike"] = { 14, 12, 76, 782 },
			["Dapqueue|spineshatter"] = { 9, 13, -23, 945 },
			["Dominus|spineshatter"] = { 9, 13, -33, 945 },
			["Syztem|spineshatter"] = { 18, 4, 92, 1032 },
			["Sonickan|thunderstrike"] = { 6, 15, -96, 752 },
			["Пиноккио|anniversary"] = { 10, 8, -47, 828 },
			["Сократ|anniversary"] = { 10, 8, -47, 840 },
			["Desm|spineshatter"] = { 11, 6, 9, 859 },
			["Mashylya|spineshatter"] = { 11, 6, 56, 858 },
			["Nosoxx|thunderstrike"] = { 7, 6, 25, 948 },
			["Bernadotte|thunderstrike"] = { 6, 6, 27, 968 },
			["Monstertilin|thunderstrike"] = { 6, 6, 24, 945 },
			["Schurkelade|spineshatter"] = { 5, 6, -106, 822 },
			["Imgæy|spineshatter"] = { 8, 2, 48, 765 },
			["Primár|spineshatter"] = { 8, 2, 55, 765 },
			["Tchiin|thunderstrike"] = { 6, 3, 17, 1007 },
			["Egirlshealer|spineshatter"] = { 3, 4, -17, 858 },
			["Gangstuh|spineshatter"] = { 3, 4, -17, 859 },
			["Brubru|spineshatter"] = { 2, 4, -30, 732 },
			["Mercatore|spineshatter"] = { 2, 4, -23, 937 },
			["Muttii|spineshatter"] = { 3, 2, -5, 1125 },
			["Myrtilles|spineshatter"] = { 3, 2, -28, 1273 },
			["Saumagén|spineshatter"] = { 5, 0, 43, 1125 },
			["Tbchypè|spineshatter"] = { 2, 2, -31, 692 },
			["Dexorym|spineshatter"] = { 3, 0, 5, 1305 },
			["Iamgooner|spineshatter"] = { 3, 0, 5, 1305 },
			["Dexory|spineshatter"] = { 2, 0, 6, 1424 },
			["Lolish|spineshatter"] = { 1, 1, 3, 945 },
			["Givilsleg|thunderstrike"] = { 0, 1, -11, 1073 },
			["Isityou|spineshatter"] = { 0, 1, -8, 1246 },
			["Koeter|spineshatter"] = { 1, 0, 8, 821 },
			["Tamár|spineshatter"] = { 1, 0, 9, 821 },
		},
	},
}

