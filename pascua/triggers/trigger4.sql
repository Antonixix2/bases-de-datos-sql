CREATE OR ALTER TRIGGER TRIG_CALCULATE_TIME
ON MISSION
AFTER UPDATE
AS
BEGIN
    DECLARE @mission INT
    DECLARE @start DATE
    DECLARE @end DATE
    DECLARE @leader CHAR(10)

    DECLARE mission_cursor CURSOR FOR
    SELECT IDMISSION, startdate, enddate, scileaderid
    FROM inserted
    WHERE enddate IS NOT NULL

    OPEN mission_cursor
    FETCH NEXT FROM mission_cursor INTO @mission, @start, @end, @leader

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- duracion
        UPDATE MISSION
        SET duration = DATEDIFF(DAY, @start, @end)
        WHERE IDMISSION = @mission


        -- ast


        DECLARE @dniA CHAR(10)
        DECLARE @rol VARCHAR(50)
        DECLARE @nameA VARCHAR(100)

        DECLARE ast_cursor CURSOR FOR
        SELECT IDASTRONAUT, rol
        FROM ASTRONAUT_MISSION
        WHERE IDMISSION = @mission

        OPEN ast_cursor
        FETCH NEXT FROM ast_cursor INTO @dniA, @rol

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @nameA = name
            FROM EMPLOYEE
            WHERE DNIEMP = @dniA

            IF @rol = 'pilot'
                INSERT INTO LOG_PARTICIPANTS VALUES (@dniA, @nameA, 'ASTRONAUT', 15)
            ELSE IF @rol = 'backup'
                INSERT INTO LOG_PARTICIPANTS VALUES (@dniA, @nameA, 'ASTRONAUT', 12)
            ELSE
                INSERT INTO LOG_PARTICIPANTS VALUES (@dniA, @nameA, 'ASTRONAUT', 10)

            FETCH NEXT FROM ast_cursor INTO @dniA, @rol
        END

        CLOSE ast_cursor
        DEALLOCATE ast_cursor


        -- sci


        DECLARE @dniS CHAR(10)
        DECLARE @nameS VARCHAR(100)

        DECLARE sci_cursor CURSOR FOR
        SELECT DNISCI
        FROM SCIENTIST_MISSION
        WHERE IDMISSION = @mission

        OPEN sci_cursor
        FETCH NEXT FROM sci_cursor INTO @dniS

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @nameS = name
            FROM EMPLOYEE
            WHERE DNIEMP = @dniS

            IF @dniS = @leader
                INSERT INTO LOG_PARTICIPANTS VALUES (@dniS, @nameS, 'SCIENTIST', 9)
            ELSE
                INSERT INTO LOG_PARTICIPANTS VALUES (@dniS, @nameS, 'SCIENTIST', 8)

            FETCH NEXT FROM sci_cursor INTO @dniS
        END

        CLOSE sci_cursor
        DEALLOCATE sci_cursor

        FETCH NEXT FROM mission_cursor INTO @mission, @start, @end, @leader
    END

    CLOSE mission_cursor
    DEALLOCATE mission_cursor
END

--prueba
--UPDATE MISSION
--SET enddate = '2025-03-10'
--WHERE IDMISSION = 1;