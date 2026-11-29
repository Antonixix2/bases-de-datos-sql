CREATE OR ALTER PROCEDURE MISSIONS_FINISHED
AS
BEGIN
    DECLARE @idmission INT
    DECLARE @desc VARCHAR(200)
    DECLARE @start DATE
    DECLARE @end DATE
    DECLARE @proposal DATE
    DECLARE @duration INT
    DECLARE @spacecraft INT
    DECLARE @leader CHAR(10)

    DECLARE @nameSC VARCHAR(100)
    DECLARE @power INT
    DECLARE @capacity DECIMAL(10,2)

    DECLARE @list VARCHAR(MAX) = ''

    DECLARE mission_cursor CURSOR FOR
    SELECT IDMISSION
    FROM MISSION
    WHERE enddate IS NOT NULL

    OPEN mission_cursor
    FETCH NEXT FROM mission_cursor INTO @idmission

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT 
            @desc = description,
            @start = startdate,
            @end = enddate,
            @proposal = ProposalDate,
            @duration = duration,
            @spacecraft = spacecraftid,
            @leader = scileaderid
        FROM MISSION
        WHERE IDMISSION = @idmission

        SELECT 
            @nameSC = name,
            @power = power,
            @capacity = capacity
        FROM SPACECRAFT
        WHERE IDSPACECRAFT = @spacecraft

        SET @list = @list +
            'Spacecraft: ' + CAST(@nameSC AS CHAR(30)) +
            'Power: ' + CAST(@power AS CHAR(15)) +
            'Capacity: ' + CAST(@capacity AS CHAR(10)) + CHAR(10) + CHAR(10)

        DECLARE @planet VARCHAR(100)
        DECLARE @galaxy VARCHAR(100)
        DECLARE @code VARCHAR(10)
        DECLARE @objective VARCHAR(300)

        SET @list = @list + SPACE(5) + 'PLANETS' + CHAR(10)
        SET @list = @list + SPACE(5) + '--------------------------------------------------------------' + CHAR(10)

        DECLARE planet_cursor CURSOR FOR
        SELECT codeplanet, objective
        FROM MISSION_PLANET
        WHERE IDMISSION = @idmission

        OPEN planet_cursor
        FETCH NEXT FROM planet_cursor INTO @code, @objective

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @planet = name, @galaxy = galaxy
            FROM PLANET
            WHERE codeplanet = @code

            SET @list = @list + SPACE(5) +
                CAST(@planet + '(' + @galaxy + ')' AS CHAR(35)) +
                CAST(@code AS CHAR(10)) + CHAR(10)

            SET @list = @list + SPACE(5) +
                'Objectives: ' + @objective + CHAR(10)

            FETCH NEXT FROM planet_cursor INTO @code, @objective
        END

        CLOSE planet_cursor
        DEALLOCATE planet_cursor

        DECLARE @dniA CHAR(10)
        DECLARE @nameA VARCHAR(100)
        DECLARE @phone CHAR(9)
        DECLARE @degreeA VARCHAR(50)
        DECLARE @rol VARCHAR(50)

        SET @list = @list + CHAR(10) + SPACE(5) + 'ASTRONAUTS' + CHAR(10)
        SET @list = @list + SPACE(5) + '--------------------------------------------------------------' + CHAR(10)

        DECLARE ast_cursor CURSOR FOR
        SELECT IDASTRONAUT, rol
        FROM ASTRONAUT_MISSION
        WHERE IDMISSION = @idmission

        OPEN ast_cursor
        FETCH NEXT FROM ast_cursor INTO @dniA, @rol

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @nameA = name, @phone = phone
            FROM EMPLOYEE
            WHERE DNIEMP = @dniA

            SELECT @degreeA = degree_ast
            FROM ASTRONAUT
            WHERE DNIAST = @dniA

            SET @list = @list + SPACE(5) +
                CAST(@nameA AS CHAR(25)) +
                CAST(@phone AS CHAR(15)) +
                CAST(@degreeA AS CHAR(25)) +
                CAST(@rol AS CHAR(15)) + CHAR(10)

            FETCH NEXT FROM ast_cursor INTO @dniA, @rol
        END

        CLOSE ast_cursor
        DEALLOCATE ast_cursor

        DECLARE @dniS CHAR(10)
        DECLARE @nameS VARCHAR(100)
        DECLARE @degreeS VARCHAR(50)

        SET @list = @list + CHAR(10) + SPACE(5) + 'SCIENTIST' + CHAR(10)
        SET @list = @list + SPACE(5) + '--------------------------------------------------------------' + CHAR(10)

        DECLARE sci_cursor CURSOR FOR
        SELECT DNISCI
        FROM SCIENTIST_MISSION
        WHERE IDMISSION = @idmission

        OPEN sci_cursor
        FETCH NEXT FROM sci_cursor INTO @dniS

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @nameS = name
            FROM EMPLOYEE
            WHERE DNIEMP = @dniS

            SELECT @degreeS = degree_sc
            FROM SCIENTIST
            WHERE DNISCI = @dniS

            IF @dniS = @leader
                SET @list = @list + SPACE(5) +
                    CAST(@nameS AS CHAR(25)) +
                    CAST(@degreeS AS CHAR(25)) +
                    'leader' + CHAR(10)
            ELSE
                SET @list = @list + SPACE(5) +
                    CAST(@nameS AS CHAR(25)) +
                    CAST(@degreeS AS CHAR(25)) +
                    'scientist' + CHAR(10)

            FETCH NEXT FROM sci_cursor INTO @dniS
        END

        CLOSE sci_cursor
        DEALLOCATE sci_cursor

        SET @list = @list + CHAR(10) +
            '***************************************' + CHAR(10) +
            CAST(@desc AS CHAR(25)) +
            'start: ' + CAST(@start AS CHAR(12)) +
            'finish: ' + CAST(@end AS CHAR(12)) + CHAR(10) +
            SPACE(35) +
            'proposed: ' + CAST(@proposal AS CHAR(12)) +
            'Total time: ' + CAST(@duration AS CHAR(10)) + CHAR(10) + CHAR(10)

        FETCH NEXT FROM mission_cursor INTO @idmission
    END

    CLOSE mission_cursor
    DEALLOCATE mission_cursor

    PRINT @list
END

--EXEC MISSIONS_FINISHED;