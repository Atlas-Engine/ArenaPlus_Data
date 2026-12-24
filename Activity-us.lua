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

ns.ACTIVITY_BY_REGION["us"] = {
	built = 1798135192,
	builtText = "2026-12-24 12:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Bouddha|raden"] = { 2, 0, 14, 336 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 336 },
			["Hewters|lei-shen"] = { 0, 1, -6, 336 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 20, 9, 54, 581 },
			["Virtuoso|raden"] = { 20, 9, 54, 582 },
			["Atreyuz|galakras"] = { 12, 9, 14, 696 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 696 },
			["Naïlo|galakras"] = { 7, 5, 154, 652 },
			["Dásh|nazgrim"] = { 3, 7, -23, 696 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 696 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 665 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 696 },
			["Nuzzles|raden"] = { 2, 7, -54, 648 },
			["Sadarade|raden"] = { 2, 7, -60, 648 },
			["Stattic|arugal-au"] = { 1, 7, -81, 549 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 516 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 696 },
			["Piratepete|raden"] = { 5, 1, 95, 516 },
			["Bouddha|raden"] = { 3, 0, 18, 336 },
			["Brètt|raden"] = { 1, 1, 23, 516 },
			["Gooseus|pagle"] = { 2, 0, 25, 409 },
			["Hustlehard|pagle"] = { 0, 2, 0, 635 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 516 },
			["Lokopoko|pagle"] = { 0, 2, 0, 705 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 516 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 336 },
			["Statticw|arugal-au"] = { 2, 0, 28, 652 },
			["Champmage|raden"] = { 1, 0, 10, 710 },
			["Hewters|lei-shen"] = { 0, 1, -6, 336 },
			["Larvá|raden"] = { 0, 1, -13, 696 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 516 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 581 },
			["Virtuoso|raden"] = { 37, 10, 104, 582 },
			["Atreyuz|galakras"] = { 12, 9, 14, 696 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 696 },
			["Miposhká|lei-shen"] = { 7, 8, 102, 779 },
			["Naïlo|galakras"] = { 7, 7, 154, 652 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 788 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 787 },
			["Dásh|nazgrim"] = { 3, 7, -23, 696 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 696 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 665 },
			["Dankorbs|pagle"] = { 4, 5, 12, 849 },
			["Fingerplay|galakras"] = { 5, 4, 31, 876 },
			["Gigawimpx|raden"] = { 4, 5, 32, 837 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 696 },
			["Nuzzles|raden"] = { 2, 7, -54, 648 },
			["Sadarade|raden"] = { 2, 7, -60, 648 },
			["Sponsorx|pagle"] = { 5, 4, -31, 858 },
			["Stattic|arugal-au"] = { 1, 7, -81, 549 },
			["Twangly|pagle"] = { 3, 5, -27, 779 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 516 },
			["Butthuff|pagle"] = { 1, 6, -27, 739 },
			["Totemzz|immerseus"] = { 4, 3, 61, 959 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 696 },
			["Piratepete|raden"] = { 5, 1, 95, 516 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 724 },
			["Forbes|pagle"] = { 1, 4, -39, 721 },
			["Nøved|pagle"] = { 3, 2, 37, 876 },
			["Theweave|raden"] = { 4, 1, 12, 784 },
			["Xander|raden"] = { 4, 1, 15, 782 },
			["Moneymay|pagle"] = { 2, 2, -6, 907 },
			["Xcen|raden"] = { 1, 3, 22, 904 },
			["Bbatta|pagle"] = { 0, 3, 0, 956 },
			["Bouddha|raden"] = { 3, 0, 18, 336 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 1022 },
			["Killstrike|immerseus"] = { 0, 3, -15, 1022 },
			["Brètt|raden"] = { 1, 1, 23, 516 },
			["Creamytotem|galakras"] = { 0, 2, 0, 794 },
			["Gooseus|pagle"] = { 2, 0, 25, 409 },
			["Hustlehard|pagle"] = { 0, 2, 0, 635 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 516 },
			["Lokopoko|pagle"] = { 0, 2, 0, 705 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 516 },
			["Reflex|raden"] = { 1, 1, 5, 862 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 336 },
			["Statticw|arugal-au"] = { 2, 0, 28, 652 },
			["Champmage|raden"] = { 1, 0, 10, 710 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 951 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 936 },
			["Drogon|immerseus"] = { 0, 1, -4, 1008 },
			["Hewters|lei-shen"] = { 0, 1, -6, 336 },
			["Larvá|raden"] = { 0, 1, -13, 696 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 516 },
			["Strikebike|pagle"] = { 0, 1, 0, 895 },
		},
	},
}

