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
	built = 1797044428,
	builtText = "2026-12-11 10:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Commitment|shekzeer"] = { 9, 1, 62, 253 },
			["Hapless|everlook"] = { 5, 3, 24, 321 },
			["Sírpressheal|auberdine"] = { 5, 3, 32, 321 },
			["Betix|shekzeer"] = { 0, 3, -13, 287 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 227 },
			["Thepríest|mirage-raceway"] = { 2, 1, 19, 340 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 309 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 227 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 309 },
			["Karnex|shekzeer"] = { 1, 1, 0, 227 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 292 },
			["Tenex|norushen"] = { 0, 2, -2, 288 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 227 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 227 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 326 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 327 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 407 },
			["Ягаа|flamegor"] = { 13, 13, 133, 407 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 438 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 437 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 464 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 482 },
			["Commitment|shekzeer"] = { 9, 1, 62, 253 },
			["Hapless|everlook"] = { 5, 4, 14, 321 },
			["Lemurians|garalon"] = { 2, 7, -30, 530 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 407 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 407 },
			["Seera|shekzeer"] = { 5, 4, 11, 556 },
			["Sharral|norushen"] = { 5, 4, 9, 560 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 321 },
			["Ceendare|auberdine"] = { 0, 8, -10, 590 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 340 },
			["Umbrás|auberdine"] = { 5, 3, 61, 482 },
			["Прокнула|flamegor"] = { 8, 0, 29, 587 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 663 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 407 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 374 },
			["Bachna|shekzeer"] = { 2, 3, 16, 466 },
			["Ineo|shekzeer"] = { 2, 3, -4, 501 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 602 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 523 },
			["Huanita|shekzeer"] = { 2, 2, -1, 458 },
			["Sangore|auberdine"] = { 0, 4, -11, 587 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 458 },
			["Савона|flamegor"] = { 1, 3, -21, 515 },
			["Хишнык|flamegor"] = { 2, 2, 20, 407 },
			["Ябо|flamegor"] = { 2, 2, 20, 587 },
			["Betix|shekzeer"] = { 0, 3, -13, 287 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 227 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 605 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 373 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 309 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 227 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 309 },
			["Gódx|shekzeer"] = { 1, 1, -3, 388 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 387 },
			["Karnex|shekzeer"] = { 1, 1, 0, 227 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 292 },
			["Liajin|shekzeer"] = { 1, 1, 3, 387 },
			["Mists|shekzeer"] = { 2, 0, 4, 472 },
			["Tenex|norushen"] = { 0, 2, -2, 288 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 587 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 227 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 227 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 326 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 514 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 514 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 327 },
		},
		[2] = {
			["Kream|shekzeer"] = { 0, 1, 0, 587 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 407 },
			["Ягаа|flamegor"] = { 13, 13, 133, 407 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 438 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 437 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 464 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 482 },
			["Commitment|shekzeer"] = { 9, 1, 62, 253 },
			["Hapless|everlook"] = { 5, 4, 14, 321 },
			["Lemurians|garalon"] = { 2, 7, -30, 530 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 407 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 407 },
			["Seera|shekzeer"] = { 5, 4, 11, 556 },
			["Sharral|norushen"] = { 5, 4, 9, 560 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 321 },
			["Ceendare|auberdine"] = { 0, 8, -10, 590 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 340 },
			["Umbrás|auberdine"] = { 5, 3, 61, 482 },
			["Прокнула|flamegor"] = { 8, 0, 29, 587 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 663 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 407 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 374 },
			["Bachna|shekzeer"] = { 2, 3, 16, 466 },
			["Ineo|shekzeer"] = { 2, 3, -4, 501 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 602 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 523 },
			["Huanita|shekzeer"] = { 2, 2, -1, 458 },
			["Sangore|auberdine"] = { 0, 4, -11, 587 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 458 },
			["Савона|flamegor"] = { 1, 3, -21, 515 },
			["Хишнык|flamegor"] = { 2, 2, 20, 407 },
			["Ябо|flamegor"] = { 2, 2, 20, 587 },
			["Betix|shekzeer"] = { 0, 3, -13, 287 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 227 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 605 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 373 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 309 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 227 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 309 },
			["Gódx|shekzeer"] = { 1, 1, -3, 388 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 387 },
			["Karnex|shekzeer"] = { 1, 1, 0, 227 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 292 },
			["Liajin|shekzeer"] = { 1, 1, 3, 387 },
			["Mists|shekzeer"] = { 2, 0, 4, 472 },
			["Tenex|norushen"] = { 0, 2, -2, 288 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 587 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 227 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 227 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 326 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 514 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 514 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 327 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 814 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 786 },
			["Kream|shekzeer"] = { 2, 2, 192, 587 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 815 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 815 },
		},
	},
}

