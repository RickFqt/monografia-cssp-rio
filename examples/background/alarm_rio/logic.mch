MACHINE
    logic
SEES
    g_types,
    g_operators,
    io_constants,
    lchip_interface,
    user_ctx
ABSTRACT_VARIABLES
    alarm_lamp,
    alarm_status,
    enable_in,  // the switch read in the current cycle
    level_in    // the level read in the current cycle
INVARIANT
    alarm_lamp : uint8_t & alarm_status : uint16_t &
    enable_in : uint8_t & level_in : uint16_t &
    alarm_lamp : {IO_ON, IO_OFF} &
    (enable_in = IO_ON & HIGH < level_in => alarm_lamp = IO_ON) &  // armed, a high level is never missed
    (not(enable_in = IO_ON) => alarm_lamp = IO_OFF) &              // disarmed, no alarm
    (not(enable_in = IO_ON) => alarm_status = STATUS_DISARMED) &
    (enable_in = IO_ON & alarm_lamp = IO_ON => alarm_status = STATUS_ALARM) &
    (enable_in = IO_ON & alarm_lamp = IO_OFF => alarm_status = STATUS_NORMAL)
INITIALISATION
    alarm_lamp := IO_OFF || alarm_status := STATUS_DISARMED ||
    enable_in := IO_OFF || level_in := 0
OPERATIONS
    user_logic =
    BEGIN
        alarm_lamp, alarm_status, enable_in, level_in :(
            alarm_lamp : uint8_t & alarm_status : uint16_t &
            enable_in : uint8_t & level_in : uint16_t &
            alarm_lamp : {IO_ON, IO_OFF} &
            (enable_in = IO_ON & HIGH < level_in => alarm_lamp = IO_ON) &
            (not(enable_in = IO_ON) => alarm_lamp = IO_OFF) &
            (not(enable_in = IO_ON) => alarm_status = STATUS_DISARMED) &
            (enable_in = IO_ON & alarm_lamp = IO_ON => alarm_status = STATUS_ALARM) &
            (enable_in = IO_ON & alarm_lamp = IO_OFF => alarm_status = STATUS_NORMAL)
        )
    END;

    po <-- get_alarm_lamp =
	PRE
		po : uint8_t
	THEN
		po := alarm_lamp
	END;

    po <-- get_alarm_status =
	PRE
		po : uint16_t
	THEN
		po := alarm_status
	END
END
