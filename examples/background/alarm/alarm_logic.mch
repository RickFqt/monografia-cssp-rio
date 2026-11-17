MACHINE
    alarm_logic

SEES alarm_ctx
CONCRETE_VARIABLES alarm, status, enabled, level
INVARIANT
    alarm : BOOL & status : NAT & enabled : BOOL & level : 0..MAX_LEVEL &
    (enabled = TRUE & HIGH < level => alarm = TRUE) &       /* armed, a high level is never missed */
    (enabled = FALSE => alarm = FALSE) &                    /* disarmed, no alarm */
    (enabled = FALSE => status = STATUS_DISARMED) &
    (enabled = TRUE & alarm = TRUE => status = STATUS_ALARM) &
    (enabled = TRUE & alarm = FALSE => status = STATUS_NORMAL)
INITIALISATION
    alarm := FALSE || status := STATUS_DISARMED || enabled := FALSE || level := 0
OPERATIONS
    sample(en, lv) =
    PRE en : BOOL & lv : 0..MAX_LEVEL THEN
        enabled := en ||
        level := lv ||
        alarm, status :(
            alarm : BOOL & status : NAT &
            (en = TRUE & HIGH < lv => alarm = TRUE) &
            (en = FALSE => alarm = FALSE) &
            (en = FALSE => status = STATUS_DISARMED) &
            (en = TRUE & alarm = TRUE => status = STATUS_ALARM) &
            (en = TRUE & alarm = FALSE => status = STATUS_NORMAL)
        )
    END;
    al <-- get_alarm = al := alarm;
    st <-- get_status = st := status
END
