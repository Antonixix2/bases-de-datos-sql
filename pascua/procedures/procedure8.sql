CREATE OR ALTER PROCEDURE MISSIONS_PARTICIPANTS
    @mission_name VARCHAR(200)
AS
BEGIN
    DECLARE @idmission INT
    DECLARE @desc VARCHAR(200)
    DECLARE @start DATE
    DECLARE @end DATE
    DECLARE @proposal DATE
    DECLARE @spacecraft INT
    DECLARE @leader CHAR(10)

    DECLARE @nameSC VARCHAR(100)
    DECLARE @power INT
    DECLARE @capacity DECIMAL(10,2)

    DECLARE @list VARCHAR(MAX) = ''

    SELECT @idmission = IDMISSION
    FROM MISSION
    WHERE description = @mission_name

    SELECT 
        @desc = description,
        @start = startdate,
        @end = enddate,
        @proposal = ProposalDate,
        @spacecraft = spacecraftid,
        @leader = scileaderid
    FROM MISSION
    WHERE IDMISSION = @idmission

    SET @list = '---------------------------------------------------------------------------------------' + CHAR(10)
    SET @list = @list + 
        CAST(@desc AS CHAR(25)) +
        'D.start: ' + CAST(@start AS CHAR(12)) +
        'D.finish: ' + CAST(ISNULL(CONVERT(VARCHAR,@end),'NULL') AS CHAR(12)) +
        'D.proposal: ' + CAST(@proposal AS CHAR(12)) + CHAR(10)

    SELECT 
        @nameSC = name,
        @power = power,
        @capacity = capacity
    FROM SPACECRAFT
    WHERE IDSPACECRAFT = @spacecraft

    SET @list = @list + '---------------------------------------------------------------------------------------' + CHAR(10)
    SET @list = @list + SPACE(5) +
        'Spacecraft: ' + CAST(@nameSC AS CHAR(15)) +
        'Power: ' + CAST(@power AS CHAR(10)) +
        'Capacity: ' + CAST(@capacity AS CHAR(10)) + CHAR(10) + CHAR(10)

    DECLARE @dniA CHAR(10)
    DECLARE @nameA VARCHAR(100)
    DECLARE @rol VARCHAR(50)
    DECLARE @dob DATE
    DECLARE @age INT

    SET @list = @list + SPACE(5) + 'Astronauts' + CHAR(10)
    SET @list = @list + SPACE(5) + '**********************************************' + CHAR(10)

    DECLARE ast_cursor CURSOR FOR
    SELECT IDASTRONAUT, rol
    FROM ASTRONAUT_MISSION
    WHERE IDMISSION = @idmission

    OPEN ast_cursor
    FETCH NEXT FROM ast_cursor INTO @dniA, @rol

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @nameA = name, @dob = dob
        FROM EMPLOYEE
        WHERE DNIEMP = @dniA

        SET @age = DATEDIFF(YEAR, @dob, GETDATE())

        SET @list = @list + SPACE(5) +
            CAST(@nameA AS CHAR(25)) +
            'age: ' + CAST(@age AS CHAR(5)) +
            CAST(@rol AS CHAR(15)) + CHAR(10)

        FETCH NEXT FROM ast_cursor INTO @dniA, @rol
    END

    CLOSE ast_cursor
    DEALLOCATE ast_cursor

    DECLARE @dniS CHAR(10)
    DECLARE @nameS VARCHAR(100)

    SET @list = @list + CHAR(10) + SPACE(5) + 'Scientist' + CHAR(10)
    SET @list = @list + SPACE(5) + '**********************************************' + CHAR(10)

    DECLARE sci_cursor CURSOR FOR
    SELECT DNISCI
    FROM SCIENTIST_MISSION
    WHERE IDMISSION = @idmission

    OPEN sci_cursor
    FETCH NEXT FROM sci_cursor INTO @dniS

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @nameS = name, @dob = dob
        FROM EMPLOYEE
        WHERE DNIEMP = @dniS

        SET @age = DATEDIFF(YEAR, @dob, GETDATE())

        IF @dniS = @leader
            SET @list = @list + SPACE(5) +
                CAST(@nameS AS CHAR(25)) +
                'age: ' + CAST(@age AS CHAR(5)) +
                CAST('scientist leader' AS CHAR(20)) + CHAR(10)
        ELSE
            SET @list = @list + SPACE(5) +
                CAST(@nameS AS CHAR(25)) +
                'age: ' + CAST(@age AS CHAR(5)) +
                CAST('scientist' AS CHAR(20)) + CHAR(10)

        FETCH NEXT FROM sci_cursor INTO @dniS
    END

    CLOSE sci_cursor
    DEALLOCATE sci_cursor

    PRINT @list
END

--EXEC MISSIONS_PARTICIPANTS 'Mars Mission';