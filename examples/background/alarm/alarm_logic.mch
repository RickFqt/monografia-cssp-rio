MACHINE
    alarm_logic

SEES alarm_ctx
CONCRETE_VARIABLES alarm, level
INVARIANT
    alarm : BOOL & level : 0..MAX_LEVEL &
    (HIGH < level => alarm = TRUE)          /* a high level is never missed */
INITIALISATION
    alarm := FALSE || level := 0
OPERATIONS
    sample(lv) =
    PRE lv : 0..MAX_LEVEL THEN
        level := lv ||
        alarm :( alarm : BOOL & (HIGH < lv => alarm = TRUE) )
    END;
    al <-- get_alarm = al := alarm
END
