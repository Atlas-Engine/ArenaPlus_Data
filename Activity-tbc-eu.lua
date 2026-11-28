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
	built = 1795903164,
	builtText = "2026-11-28 04:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ilovejade|spineshatter"] = { 1, 0, 2, 15 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 4, 3, 4, 105 },
			["Rli|spineshatter"] = { 6, 1, -12, 79 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 105 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 78 },
			["Ilovejade|spineshatter"] = { 1, 0, 2, 15 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 4, 3, 4, 105 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 15 },
			["Mblol|spineshatter"] = { 3, 4, 8, 342 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 312 },
			["Rli|spineshatter"] = { 6, 1, -12, 79 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 105 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 78 },
			["Invinciblexx|spineshatter"] = { 4, 2, -23, 285 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 285 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 285 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 4, 3, 4, 105 },
			["Ilovejade|spineshatter"] = { 5, 2, -21, 15 },
			["Mblol|spineshatter"] = { 3, 4, 8, 342 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 312 },
			["Rli|spineshatter"] = { 6, 1, -12, 79 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 105 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 78 },
			["Invinciblexx|spineshatter"] = { 4, 2, -23, 285 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 285 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 285 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 16, 2, 52, 1418 },
			["Stupidänimal|spineshatter"] = { 16, 2, 51, 1417 },
			["Izabelyrg|spineshatter"] = { 12, 4, 25, 1301 },
			["Thadoraa|spineshatter"] = { 12, 4, 63, 1185 },
			["Ellilol|thunderstrike"] = { 8, 5, -12, 105 },
			["Shadøwsfall|thunderstrike"] = { 8, 5, -12, 105 },
			["Alisanne|spineshatter"] = { 3, 7, -35, 1418 },
			["Sheezlong|spineshatter"] = { 3, 7, -35, 1365 },
			["Ilovejade|spineshatter"] = { 6, 2, -20, 15 },
			["Invinciblexx|spineshatter"] = { 5, 2, -22, 285 },
			["Mblol|spineshatter"] = { 3, 4, 8, 342 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 312 },
			["Rli|spineshatter"] = { 6, 1, -12, 79 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 78 },
			["Gushers|spineshatter"] = { 4, 2, 7, 1295 },
			["Matteex|spineshatter"] = { 4, 1, 30, 1185 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 285 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 285 },
			["Iggysmalls|spineshatter"] = { 0, 1, -18, 1342 },
		},
	},
}

