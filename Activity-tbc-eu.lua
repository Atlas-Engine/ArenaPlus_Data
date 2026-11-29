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
	built = 1795953557,
	builtText = "2026-11-29 06:59 AM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Orcabrina|spineshatter"] = { 15, 8, 12, 564 },
			["Sustanøn|spineshatter"] = { 15, 8, 10, 565 },
			["Пиноккио|anniversary"] = { 14, 7, 36, 535 },
			["Сократ|anniversary"] = { 14, 7, 36, 576 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 585 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 24, 21, -40, 722 },
			["Shadøwsfall|thunderstrike"] = { 24, 21, -40, 726 },
			["Orcabrina|spineshatter"] = { 30, 14, 87, 564 },
			["Sustanøn|spineshatter"] = { 30, 14, 83, 565 },
			["Пиноккио|anniversary"] = { 16, 10, 14, 535 },
			["Сократ|anniversary"] = { 16, 10, 14, 576 },
			["Crymez|thunderstrike"] = { 11, 7, 12, 765 },
			["Darcula|thunderstrike"] = { 11, 7, 12, 765 },
			["Daisyqt|spineshatter"] = { 9, 7, 32, 585 },
			["Bimbolo|spineshatter"] = { 8, 7, 23, 735 },
			["Davedosx|spineshatter"] = { 7, 3, -5, 828 },
			["Milkywetspot|spineshatter"] = { 7, 3, 10, 839 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 855 },
			["Invinciblexx|spineshatter"] = { 5, 2, -21, 806 },
			["Mblol|spineshatter"] = { 3, 4, 8, 1182 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 1152 },
			["Rli|spineshatter"] = { 6, 1, -12, 919 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 917 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 1125 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 1125 },
		},
	},
}

