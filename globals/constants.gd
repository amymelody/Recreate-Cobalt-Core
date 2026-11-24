extends Node

const SHIP_PART_SPACING := 48.0
const SHIP_MOVE_DURATION := 0.16
const SHIP_MOVE_TWEEN_EASE := Tween.EASE_IN_OUT
const SHIP_MOVE_TWEEN_TRANS := Tween.TRANS_QUINT

const CANNON_FIRE_ANIM_NAME := "cannon_fire"
const SHIP_HIT_ANIM_NAME := "hit"

static var HULL_COLOR := Color.hex(0xf83955ff)
static var HULL_MISSING_COLOR := Color.hex(0x450f38ff)
static var SHIELD_COLOR := Color.hex(0x75bef6ff)
static var SHIELD_MISSING_COLOR := Color.hex(0x1b2e51ff)
static var TEMP_SHIELD_COLOR := Color.hex(0xf16cf9ff)

const PLAYER_SHIP_HEALTH_Y_POS := 10
const PLAYER_SHIP_STATUS_Y_POS := 35
const ENEMY_SHIP_HEALTH_Y_POS := -10
const ENEMY_SHIP_STATUS_Y_POS := -35

const INTENT_Y_POS := 10

const CARD_MOVE_DURATION := 0.12
const CARD_HOVER_Y_OFFSET := -15
