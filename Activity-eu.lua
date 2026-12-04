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

ns.ACTIVITY_BY_REGION["eu"] = {
	built = 1796407239,
	builtText = "2026-12-04 01:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
		[1] = {
			["Flárín|shekzeer"] = { 1, 0, 4, 6 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 5, -30, 48 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 48 },
			["Рыкай|flamegor"] = { 5, 1, 76, 48 },
			["Holylax|garalon"] = { 3, 1, 13, 48 },
			["Longshen|everlook"] = { 0, 2, 0, 48 },
			["Skorpiys|norushen"] = { 2, 0, 10, 51 },
		},
	},
	[3] = {  -- the last 3 hour(s)
		[1] = {
			["Flárín|shekzeer"] = { 1, 0, 4, 6 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 5, -30, 48 },
			["Longshen|everlook"] = { 3, 5, 287, 48 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 48 },
			["Inhale|hoptallus"] = { 3, 3, 288, 85 },
			["Рыкай|flamegor"] = { 5, 1, 76, 48 },
			["Holylax|garalon"] = { 3, 1, 13, 48 },
			["Bulba|auberdine"] = { 0, 3, 0, 113 },
			["Cendriier|auberdine"] = { 0, 3, 0, 72 },
			["Tamr|auberdine"] = { 0, 3, 0, 64 },
			["Skorpiys|norushen"] = { 2, 0, 10, 51 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 74 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 70 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 91 },
		},
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Flárín|shekzeer"] = { 1, 0, 4, 6 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 5, -30, 48 },
			["Longshen|everlook"] = { 3, 5, 287, 48 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 48 },
			["Inhale|hoptallus"] = { 3, 3, 288, 85 },
			["Рыкай|flamegor"] = { 5, 1, 76, 48 },
			["Holylax|garalon"] = { 3, 1, 13, 48 },
			["Bulba|auberdine"] = { 0, 3, 0, 113 },
			["Cendriier|auberdine"] = { 0, 3, 0, 72 },
			["Tamr|auberdine"] = { 0, 3, 0, 64 },
			["Skorpiys|norushen"] = { 2, 0, 10, 51 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 74 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 70 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 91 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Flárín|shekzeer"] = { 1, 0, 4, 6 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 5, -30, 48 },
			["Longshen|everlook"] = { 3, 5, 287, 48 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 48 },
			["Inhale|hoptallus"] = { 3, 3, 288, 85 },
			["Рыкай|flamegor"] = { 5, 1, 76, 48 },
			["Holylax|garalon"] = { 3, 1, 13, 48 },
			["Bulba|auberdine"] = { 0, 3, 0, 113 },
			["Cendriier|auberdine"] = { 0, 3, 0, 72 },
			["Tamr|auberdine"] = { 0, 3, 0, 64 },
			["Skorpiys|norushen"] = { 2, 0, 10, 51 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 74 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 70 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 91 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Marlk|shekzeer"] = { 25, 11, 21, 948 },
			["Savexx|shekzeer"] = { 18, 15, -16, 982 },
			["Andysgone|shekzeer"] = { 7, 14, -62, 1130 },
			["Frannkytv|shekzeer"] = { 11, 10, -30, 948 },
			["Kobra|shekzeer"] = { 7, 14, -62, 1128 },
			["Lilfeather|shekzeer"] = { 12, 7, 55, 1128 },
			["Hitofzaza|shekzeer"] = { 12, 5, 57, 1178 },
			["Rodnichekx|shekzeer"] = { 12, 5, 90, 1179 },
			["Прокнула|flamegor"] = { 8, 8, 51, 1308 },
			["Шаманнутая|flamegor"] = { 8, 8, 100, 1352 },
			["Cõmbustz|shekzeer"] = { 7, 7, 31, 1229 },
			["Rainbowrider|shekzeer"] = { 7, 7, 12, 1229 },
			["Yezze|garalon"] = { 10, 4, 100, 1221 },
			["Xpa|everlook"] = { 7, 3, 27, 1038 },
			["Dersdog|shekzeer"] = { 4, 5, -5, 1004 },
			["Sofear|everlook"] = { 5, 3, -6, 1344 },
			["Вполпинка|flamegor"] = { 3, 5, -18, 1128 },
			["Dkv|garalon"] = { 1, 6, -10, 1338 },
			["Gódx|shekzeer"] = { 3, 4, -11, 1112 },
			["Hopedieslast|shekzeer"] = { 6, 1, 46, 948 },
			["Paggi|shekzeer"] = { 3, 4, 55, 990 },
			["Tuffax|shekzeer"] = { 3, 4, 55, 991 },
			["Сенжермэн|flamegor"] = { 1, 6, -25, 1405 },
			["Cuckmycoocon|shekzeer"] = { 0, 5, -20, 1328 },
			["Kakalocko|shekzeer"] = { 2, 3, -2, 1292 },
			["Legìlímens|auberdine"] = { 0, 5, -26, 1180 },
			["Parkettaszeg|shekzeer"] = { 3, 2, 5, 1092 },
			["ßlinkd|shekzeer"] = { 3, 2, 11, 1093 },
			["ßonnießlue|shekzeer"] = { 3, 2, -11, 1215 },
			["Tilirao|mirage-raceway"] = { 0, 5, -17, 948 },
			["Triplepizza|shekzeer"] = { 0, 5, -24, 1329 },
			["Yhwatch|shekzeer"] = { 3, 2, -7, 1198 },
			["Batix|shekzeer"] = { 1, 3, -6, 1182 },
			["Keyoo|shekzeer"] = { 3, 1, 21, 1308 },
			["Luicya|everlook"] = { 0, 4, 0, 965 },
			["Дэрмейстер|flamegor"] = { 0, 4, -24, 1232 },
			["Grumpyolbaby|shekzeer"] = { 3, 0, 20, 948 },
			["Rainbôwrider|shekzeer"] = { 0, 3, -26, 1199 },
			["Sumtinrother|shekzeer"] = { 0, 3, -26, 1200 },
			["Zhili|hoptallus"] = { 2, 1, 20, 1308 },
			["Abdiwallahi|shekzeer"] = { 2, 0, 12, 1308 },
			["Cavitas|everlook"] = { 2, 0, 18, 1200 },
			["Domnox|auberdine"] = { 0, 2, -14, 1277 },
			["Xuen|everlook"] = { 2, 0, 20, 1128 },
			["Betix|shekzeer"] = { 0, 1, -9, 1128 },
			["Flárín|shekzeer"] = { 1, 0, 4, 6 },
			["Jrabbit|shekzeer"] = { 0, 1, -1, 1128 },
			["Nightstream|hoptallus"] = { 0, 1, -8, 1308 },
			["Sapmere|auberdine"] = { 0, 1, -7, 1288 },
			["Tchaktchac|auberdine"] = { 0, 1, -6, 1277 },
			["Zirkniaq|shekzeer"] = { 0, 1, 0, 1128 },
			["Сэнжер|flamegor"] = { 0, 1, -4, 1220 },
		},
		[2] = {
			["Golmash|shekzeer"] = { 3, 8, -55, 48 },
			["Holylax|garalon"] = { 6, 2, 20, 48 },
			["Longshen|everlook"] = { 3, 5, 287, 48 },
			["Aramorth|mirage-raceway"] = { 5, 1, 22, 48 },
			["Inhale|hoptallus"] = { 3, 3, 288, 85 },
			["Lazinka|norushen"] = { 5, 1, 9, 1308 },
			["Рыкай|flamegor"] = { 5, 1, 76, 48 },
			["Bulba|auberdine"] = { 0, 3, 0, 113 },
			["Cendriier|auberdine"] = { 0, 3, 0, 72 },
			["Tamr|auberdine"] = { 0, 3, 0, 64 },
			["Screwella|firemaw"] = { 0, 2, 0, 1308 },
			["Skorpiys|norushen"] = { 2, 0, 10, 51 },
			["Гаррош|flamegor"] = { 2, 0, 6, 1308 },
			["Angrycubanx|shekzeer"] = { 1, 0, 1, 74 },
			["Savexx|shekzeer"] = { 1, 0, 4, 1308 },
			["Snaredog|shekzeer"] = { 1, 0, 22, 70 },
			["ßenimãru|shekzeer"] = { 1, 0, 96, 1371 },
			["Therealfq|shekzeer"] = { 1, 0, 2, 91 },
		},
	},
}

