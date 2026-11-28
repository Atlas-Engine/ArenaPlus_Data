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
	built = 1795899563,
	builtText = "2026-11-28 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 4, 3, 4, 45 },
			["Rli|spineshatter"] = { 6, 1, -12, 19 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 45 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 18 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 4, 3, 4, 45 },
			["Rli|spineshatter"] = { 6, 1, -12, 19 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 45 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 18 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 4, 3, 4, 45 },
			["Mblol|spineshatter"] = { 3, 4, 8, 282 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 252 },
			["Rli|spineshatter"] = { 6, 1, -12, 19 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 45 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 18 },
			["Ilovejade|spineshatter"] = { 4, 2, -23, 274 },
			["Invinciblexx|spineshatter"] = { 4, 2, -23, 225 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 225 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 225 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 4, 3, 4, 45 },
			["Mblol|spineshatter"] = { 3, 4, 8, 282 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 252 },
			["Rli|spineshatter"] = { 6, 1, -12, 19 },
			["Shadøwsfall|thunderstrike"] = { 4, 3, 4, 45 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 18 },
			["Ilovejade|spineshatter"] = { 4, 2, -23, 274 },
			["Invinciblexx|spineshatter"] = { 4, 2, -23, 225 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 225 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 225 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Ellilol|thunderstrike"] = { 13, 10, -47, 45 },
			["Shadøwsfall|thunderstrike"] = { 13, 10, -47, 45 },
			["Thadoraa|spineshatter"] = { 14, 7, 46, 1125 },
			["Quernx|spineshatter"] = { 16, 2, 52, 1358 },
			["Stupidänimal|spineshatter"] = { 16, 2, 51, 1357 },
			["Izabelyrg|spineshatter"] = { 12, 4, 25, 1241 },
			["Ggnextdisc|spineshatter"] = { 5, 6, -22, 1431 },
			["Milevabog|spineshatter"] = { 5, 6, 0, 1433 },
			["Alisanne|spineshatter"] = { 3, 7, -35, 1358 },
			["Sheezlong|spineshatter"] = { 3, 7, -35, 1305 },
			["Ilovejade|spineshatter"] = { 5, 2, -22, 274 },
			["Invinciblexx|spineshatter"] = { 5, 2, -22, 225 },
			["Mblol|spineshatter"] = { 3, 4, 8, 282 },
			["Notagainqt|spineshatter"] = { 3, 4, 8, 252 },
			["Rli|spineshatter"] = { 6, 1, -12, 19 },
			["Summerjam|spineshatter"] = { 6, 1, -12, 18 },
			["Gushers|spineshatter"] = { 4, 2, 7, 1235 },
			["Matteex|spineshatter"] = { 4, 1, 30, 1125 },
			["Bonzilla|spineshatter"] = { 0, 1, -6, 225 },
			["Desecrætion|spineshatter"] = { 0, 1, -6, 225 },
			["Iggysmalls|spineshatter"] = { 0, 1, -18, 1282 },
		},
	},
}

