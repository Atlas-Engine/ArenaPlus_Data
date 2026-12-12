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
	built = 1797048028,
	builtText = "2026-12-11 11:00 PM",
	windows = { 1, 3, 6, 12, 24 },
	[1] = {  -- the last 1 hour(s)
	},
	[3] = {  -- the last 3 hour(s)
	},
	[6] = {  -- the last 6 hour(s)
		[1] = {
			["Commitment|shekzeer"] = { 9, 1, 62, 313 },
			["Betix|shekzeer"] = { 0, 3, -13, 347 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 287 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 287 },
			["Karnex|shekzeer"] = { 1, 1, 0, 287 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 352 },
			["Tenex|norushen"] = { 0, 2, -2, 348 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 287 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 287 },
		},
	},
	[12] = {  -- the last 12 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 467 },
			["Ягаа|flamegor"] = { 13, 13, 133, 467 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 498 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 497 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 524 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 542 },
			["Commitment|shekzeer"] = { 9, 1, 62, 313 },
			["Hapless|everlook"] = { 5, 4, 14, 381 },
			["Lemurians|garalon"] = { 2, 7, -30, 590 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 467 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 467 },
			["Seera|shekzeer"] = { 5, 4, 11, 616 },
			["Sharral|norushen"] = { 5, 4, 9, 620 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 381 },
			["Ceendare|auberdine"] = { 0, 8, -10, 650 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 400 },
			["Umbrás|auberdine"] = { 5, 3, 61, 542 },
			["Прокнула|flamegor"] = { 8, 0, 29, 647 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 467 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 434 },
			["Bachna|shekzeer"] = { 2, 3, 16, 526 },
			["Ineo|shekzeer"] = { 2, 3, -4, 561 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 662 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 583 },
			["Huanita|shekzeer"] = { 2, 2, -1, 518 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 518 },
			["Савона|flamegor"] = { 1, 3, -21, 575 },
			["Хишнык|flamegor"] = { 2, 2, 20, 467 },
			["Ябо|flamegor"] = { 2, 2, 20, 647 },
			["Betix|shekzeer"] = { 0, 3, -13, 347 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 287 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 665 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 433 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 369 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 287 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 369 },
			["Gódx|shekzeer"] = { 1, 1, -3, 448 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 447 },
			["Karnex|shekzeer"] = { 1, 1, 0, 287 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 352 },
			["Liajin|shekzeer"] = { 1, 1, 3, 447 },
			["Mists|shekzeer"] = { 2, 0, 4, 532 },
			["Sangore|auberdine"] = { 0, 2, -6, 647 },
			["Tenex|norushen"] = { 0, 2, -2, 348 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 647 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 287 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 287 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 386 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 574 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 574 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 387 },
		},
		[2] = {
			["Kream|shekzeer"] = { 0, 1, 0, 647 },
		},
	},
	[24] = {  -- the last 24 hour(s)
		[1] = {
			["Камбрес|flamegor"] = { 13, 13, 133, 467 },
			["Ягаа|flamegor"] = { 13, 13, 133, 467 },
			["Tastemydmg|shekzeer"] = { 4, 10, -33, 498 },
			["Tyralíon|shekzeer"] = { 4, 10, -33, 497 },
			["Missisclone|shekzeer"] = { 9, 4, 52, 524 },
			["Bobbysta|auberdine"] = { 6, 6, 2, 542 },
			["Commitment|shekzeer"] = { 9, 1, 62, 313 },
			["Hapless|everlook"] = { 5, 4, 14, 381 },
			["Lemurians|garalon"] = { 2, 7, -30, 590 },
			["Ngmi|shekzeer"] = { 7, 2, -2, 467 },
			["Plåýßøt|shekzeer"] = { 7, 2, -2, 467 },
			["Seera|shekzeer"] = { 5, 4, 11, 616 },
			["Sharral|norushen"] = { 5, 4, 9, 620 },
			["Sírpressheal|auberdine"] = { 5, 4, 23, 381 },
			["Ceendare|auberdine"] = { 0, 8, -10, 650 },
			["Thepríest|mirage-raceway"] = { 5, 3, 29, 400 },
			["Umbrás|auberdine"] = { 5, 3, 61, 542 },
			["Прокнула|flamegor"] = { 8, 0, 29, 647 },
			["Шаманнутая|flamegor"] = { 8, 0, 32, 723 },
			["Cherryontop|shekzeer"] = { 4, 3, 39, 467 },
			["Smashbangz|shekzeer"] = { 4, 3, 62, 434 },
			["Bachna|shekzeer"] = { 2, 3, 16, 526 },
			["Ineo|shekzeer"] = { 2, 3, -4, 561 },
			["Angrycubanx|shekzeer"] = { 4, 0, 12, 662 },
			["Bàdcát|auberdine"] = { 1, 3, -5, 583 },
			["Huanita|shekzeer"] = { 2, 2, -1, 518 },
			["Sangore|auberdine"] = { 0, 4, -11, 647 },
			["Tackiella|shekzeer"] = { 2, 2, -1, 518 },
			["Савона|flamegor"] = { 1, 3, -21, 575 },
			["Хишнык|flamegor"] = { 2, 2, 20, 467 },
			["Ябо|flamegor"] = { 2, 2, 20, 647 },
			["Betix|shekzeer"] = { 0, 3, -13, 347 },
			["Plåýbøt|shekzeer"] = { 2, 1, -5, 287 },
			["Qwanya|shekzeer"] = { 3, 0, 12, 665 },
			["Ruzha|shekzeer"] = { 2, 1, -5, 433 },
			["Cavitonnee|everlook"] = { 2, 0, 11, 369 },
			["Fatorbz|shekzeer"] = { 0, 2, -14, 287 },
			["Fiftyzen|everlook"] = { 2, 0, 11, 369 },
			["Gódx|shekzeer"] = { 1, 1, -3, 448 },
			["Jrabbit|shekzeer"] = { 0, 2, -7, 447 },
			["Karnex|shekzeer"] = { 1, 1, 0, 287 },
			["Keyoo|shekzeer"] = { 1, 1, 9, 352 },
			["Liajin|shekzeer"] = { 1, 1, 3, 447 },
			["Mists|shekzeer"] = { 2, 0, 4, 532 },
			["Tenex|norushen"] = { 0, 2, -2, 348 },
			["Bláckwarrior|shekzeer"] = { 1, 0, 3, 647 },
			["Dahshi|shekzeer"] = { 0, 1, -3, 287 },
			["Dogfight|shekzeer"] = { 1, 0, 18, 287 },
			["Knouckouds|auberdine"] = { 0, 1, -8, 386 },
			["Satåntrapbot|shekzeer"] = { 1, 0, 1, 574 },
			["Vercettixx|shekzeer"] = { 1, 0, 3, 574 },
			["Woodsboro|auberdine"] = { 0, 1, -8, 387 },
		},
		[2] = {
			["Doublecheese|shekzeer"] = { 2, 2, 48, 874 },
			["Frannkytv|shekzeer"] = { 2, 2, 43, 846 },
			["Kream|shekzeer"] = { 2, 2, 192, 647 },
			["Цианидвектор|flamegor"] = { 2, 2, 33, 875 },
			["Srtwhippa|everlook"] = { 2, 1, 48, 875 },
		},
	},
}

