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
    level_in   // the level read in the current cycle
INVARIANT
    alarm_lamp : uint8_t & level_in : uint16_t &
    alarm_lamp : {IO_ON, IO_OFF} &
    (HIGH < level_in => alarm_lamp = IO_ON)    // a high level is never missed
INITIALISATION
    alarm_lamp := IO_OFF || level_in := 0
OPERATIONS
    user_logic =
    BEGIN
        alarm_lamp, level_in :(
            alarm_lamp : uint8_t & level_in : uint16_t &
            alarm_lamp : {IO_ON, IO_OFF} &
            (HIGH < level_in => alarm_lamp = IO_ON)
        )
    END;

    po <-- get_alarm_lamp =
	PRE
		po : uint8_t
	THEN
		po := alarm_lamp
	END
END
