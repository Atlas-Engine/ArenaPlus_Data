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
	built = 1798145991,
	builtText = "2026-12-24 03:59 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 129 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Absolutzero|nazgrim"] = { 3, 0, 19, 129 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Ynweaver|nazgrim"] = { 1, 7, -70, 696 },
			["Piratepete|raden"] = { 5, 1, 95, 696 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 129 },
			["Bouddha|raden"] = { 3, 0, 18, 516 },
			["Brètt|raden"] = { 1, 1, 23, 696 },
			["Gooseus|pagle"] = { 2, 0, 25, 589 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 696 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 696 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 516 },
			["Hewters|lei-shen"] = { 0, 1, -6, 516 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 696 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Äñtòñçhígûrh|raden"] = { 37, 10, 104, 761 },
			["Virtuoso|raden"] = { 37, 10, 104, 762 },
			["Atreyuz|galakras"] = { 12, 9, 14, 876 },
			["Dankenbrew|lei-shen"] = { 12, 9, -1, 876 },
			["Miposhká|lei-shen"] = { 7, 8, 102, 959 },
			["Naïlo|galakras"] = { 7, 7, 154, 832 },
			["Drewwd|nazgrim"] = { 7, 6, 13, 968 },
			["Lukehunts|nazgrim"] = { 7, 6, -9, 967 },
			["Dásh|nazgrim"] = { 3, 7, -23, 876 },
			["Lukexl|nazgrim"] = { 3, 7, -28, 876 },
			["Bichsluvsosa|pagle"] = { 4, 5, 6, 845 },
			["Dankorbs|pagle"] = { 4, 5, 12, 1029 },
			["Fingerplay|galakras"] = { 5, 4, 31, 1056 },
			["Gigawimpx|raden"] = { 4, 5, 32, 1017 },
			["Lukangaruko|pagle"] = { 1, 8, -16, 876 },
			["Nuzzles|raden"] = { 2, 7, -54, 828 },
			["Sadarade|raden"] = { 2, 7, -60, 828 },
			["Sponsorx|pagle"] = { 5, 4, -31, 1038 },
			["Stattic|arugal-au"] = { 1, 7, -81, 729 },
			["Twangly|pagle"] = { 3, 5, -27, 959 },
			["Ynweaver|nazgrim"] = { 1, 7, -70, 696 },
			["Butthuff|pagle"] = { 1, 6, -27, 919 },
			["Totemzz|immerseus"] = { 4, 3, 61, 1139 },
			["Nurfthemonk|raden"] = { 4, 2, 20, 876 },
			["Piratepete|raden"] = { 5, 1, 95, 696 },
			["Bagelcave|nazgrim"] = { 1, 4, -24, 904 },
			["Forbes|pagle"] = { 1, 4, -39, 901 },
			["Nøved|pagle"] = { 3, 2, 37, 1056 },
			["Theweave|raden"] = { 4, 1, 12, 964 },
			["Xander|raden"] = { 4, 1, 15, 962 },
			["Moneymay|pagle"] = { 2, 2, -6, 1087 },
			["Xcen|raden"] = { 1, 3, 22, 1084 },
			["Absolutzero|nazgrim"] = { 3, 0, 19, 129 },
			["Bbatta|pagle"] = { 0, 3, 0, 1136 },
			["Bouddha|raden"] = { 3, 0, 18, 516 },
			["Daburghcuz|pagle"] = { 0, 3, -22, 1202 },
			["Killstrike|immerseus"] = { 0, 3, -15, 1202 },
			["Brètt|raden"] = { 1, 1, 23, 696 },
			["Creamytotem|galakras"] = { 0, 2, 0, 974 },
			["Gooseus|pagle"] = { 2, 0, 25, 589 },
			["Hustlehard|pagle"] = { 0, 2, 0, 815 },
			["Juliuscaesar|pagle"] = { 2, 0, 31, 696 },
			["Lokopoko|pagle"] = { 0, 2, 0, 885 },
			["Poizøønzx|galakras"] = { 1, 1, 7, 696 },
			["Reflex|raden"] = { 1, 1, 5, 1042 },
			["Skeletonzx|galakras"] = { 0, 2, -25, 516 },
			["Statticw|arugal-au"] = { 2, 0, 28, 832 },
			["Champmage|raden"] = { 1, 0, 10, 890 },
			["Dankenstein|lei-shen"] = { 0, 1, -5, 1131 },
			["Dankshots|lei-shen"] = { 0, 1, -6, 1116 },
			["Drogon|immerseus"] = { 0, 1, -4, 1188 },
			["Hewters|lei-shen"] = { 0, 1, -6, 516 },
			["Larvá|raden"] = { 0, 1, -13, 876 },
			["Pzychoze|lei-shen"] = { 0, 1, -11, 696 },
			["Strikebike|pagle"] = { 0, 1, 0, 1075 },
		},
	},
}

