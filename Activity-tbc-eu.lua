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
	built = 1798833562,
	builtText = "2027-01-01 02:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Praysx|spineshatter"] = { 6, 6, -70, 60 },
			["Scratm|spineshatter"] = { 6, 6, -35, 58 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 36 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Praysx|spineshatter"] = { 6, 6, -70, 60 },
			["Scratm|spineshatter"] = { 6, 6, -35, 58 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 36 },
			["Clivv|spineshatter"] = { 3, 3, 6, 64 },
			["Ilovejade|spineshatter"] = { 2, 1, 6, 90 },
			["Invinciblexx|spineshatter"] = { 2, 1, 6, 89 },
			["Maviax|spineshatter"] = { 1, 0, 8, 165 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 165 },
			["Schurkelade|spineshatter"] = { 0, 1, -19, 72 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 199 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 198 },
			["Praysx|spineshatter"] = { 6, 6, -70, 60 },
			["Scratm|spineshatter"] = { 6, 6, -35, 58 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 36 },
			["Mblol|spineshatter"] = { 3, 5, -47, 215 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 215 },
			["Clivv|spineshatter"] = { 3, 3, 6, 64 },
			["Ilovejade|spineshatter"] = { 2, 1, 6, 90 },
			["Invinciblexx|spineshatter"] = { 2, 1, 6, 89 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 342 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 310 },
			["Brubru|spineshatter"] = { 0, 1, -17, 317 },
			["Lolish|spineshatter"] = { 0, 1, -9, 327 },
			["Maviax|spineshatter"] = { 1, 0, 8, 165 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 286 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 165 },
			["Schurkelade|spineshatter"] = { 0, 1, -19, 72 },
			["Syztem|spineshatter"] = { 0, 1, -14, 278 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 199 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 198 },
			["Praysx|spineshatter"] = { 6, 6, -70, 60 },
			["Scratm|spineshatter"] = { 6, 6, -35, 58 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 36 },
			["Mblol|spineshatter"] = { 3, 5, -47, 215 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 215 },
			["Clivv|spineshatter"] = { 3, 3, 6, 64 },
			["Ilovejade|spineshatter"] = { 2, 1, 6, 90 },
			["Invinciblexx|spineshatter"] = { 2, 1, 6, 89 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 342 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 310 },
			["Brubru|spineshatter"] = { 0, 1, -17, 317 },
			["Lolish|spineshatter"] = { 0, 1, -9, 327 },
			["Maviax|spineshatter"] = { 1, 0, 8, 165 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 286 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 165 },
			["Schurkelade|spineshatter"] = { 0, 1, -19, 72 },
			["Syztem|spineshatter"] = { 0, 1, -14, 278 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Quernx|spineshatter"] = { 9, 4, 34, 199 },
			["Stupidänimal|spineshatter"] = { 9, 4, 34, 198 },
			["Praysx|spineshatter"] = { 6, 6, -70, 60 },
			["Scratm|spineshatter"] = { 6, 6, -35, 58 },
			["Gougerx|spineshatter"] = { 10, 1, 13, 1245 },
			["Nosoxx|thunderstrike"] = { 4, 6, -49, 36 },
			["Mblol|spineshatter"] = { 3, 6, -67, 215 },
			["Fbiopenop|spineshatter"] = { 3, 4, -50, 215 },
			["Clivv|spineshatter"] = { 3, 3, 6, 64 },
			["Ilovejade|spineshatter"] = { 2, 1, 6, 90 },
			["Invinciblexx|spineshatter"] = { 2, 1, 6, 89 },
			["Glf|spineshatter"] = { 2, 0, 8, 1187 },
			["Myrtilles|spineshatter"] = { 2, 0, 10, 342 },
			["Bernadotte|thunderstrike"] = { 1, 0, 3, 310 },
			["Brubru|spineshatter"] = { 0, 1, -17, 317 },
			["Kugellblitz|spineshatter"] = { 1, 0, 4, 1169 },
			["Lolish|spineshatter"] = { 0, 1, -9, 327 },
			["Maviax|spineshatter"] = { 1, 0, 8, 165 },
			["Mdmaxlockx|spineshatter"] = { 1, 0, 5, 1216 },
			["Monstertilin|thunderstrike"] = { 1, 0, 3, 286 },
			["Notagainqt|spineshatter"] = { 0, 1, -17, 1326 },
			["Pipøup|spineshatter"] = { 1, 0, 8, 165 },
			["Schurkelade|spineshatter"] = { 0, 1, -19, 72 },
			["Syztem|spineshatter"] = { 0, 1, -14, 278 },
		},
	},
}

