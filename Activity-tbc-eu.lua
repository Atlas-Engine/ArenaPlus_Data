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
	built = 1796295559,
	builtText = "2026-12-03 05:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 705 },
			["Hurtie|spineshatter"] = { 9, 2, 37, 636 },
			["Zanven|spineshatter"] = { 9, 2, 34, 636 },
			["Clivv|spineshatter"] = { 3, 7, -30, 620 },
			["Daisyqt|spineshatter"] = { 3, 7, -31, 618 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 705 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 705 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Zazazazaa|spineshatter"] = { 9, 5, 9, 705 },
			["Ellilol|thunderstrike"] = { 9, 3, 61, 889 },
			["Shadøwsfall|thunderstrike"] = { 9, 3, 61, 889 },
			["Hurtie|spineshatter"] = { 9, 2, 37, 636 },
			["Imgæy|spineshatter"] = { 6, 5, -27, 808 },
			["Primár|spineshatter"] = { 6, 5, -34, 808 },
			["Zanven|spineshatter"] = { 9, 2, 34, 636 },
			["Clivv|spineshatter"] = { 3, 7, -30, 620 },
			["Daisyqt|spineshatter"] = { 3, 7, -31, 618 },
			["Rubyjunior|thunderstrike"] = { 8, 2, 10, 978 },
			["Vidykravicka|thunderstrike"] = { 8, 2, -8, 978 },
			["Lôlgroundit|spineshatter"] = { 5, 3, 34, 772 },
			["Nutcracky|spineshatter"] = { 5, 3, 17, 774 },
			["Snupydawg|spineshatter"] = { 4, 4, -22, 837 },
			["Aaliyah|spineshatter"] = { 2, 0, 10, 705 },
			["Japuni|spineshatter"] = { 1, 0, 2, 875 },
			["Morphh|spineshatter"] = { 1, 0, 2, 879 },
			["Takbirlol|spineshatter"] = { 0, 1, -15, 705 },
		},
	},
}

