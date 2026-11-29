CREATE OR ALTER PROCEDURE NON_PARTICIPANTS
AS
BEGIN
    DECLARE @dni CHAR(10)
    DECLARE @name VARCHAR(100)
    DECLARE @dob DATE
    DECLARE @phone CHAR(9)
    DECLARE @age INT

    DECLARE @phd BIT
    DECLARE @years INT
    DECLARE @training BIT
    DECLARE @degreeA VARCHAR(50)

    DECLARE @degreeS VARCHAR(50)

    DECLARE @list VARCHAR(MAX) = ''

    SET @list = 'ASTRONAUTS' + CHAR(10)
    SET @list = @list + '------------------------------------------------------------------' + CHAR(10)

    DECLARE ast_cursor CURSOR FOR
    SELECT DNIAST
    FROM ASTRONAUT
    WHERE DNIAST NOT IN (
        SELECT IDASTRONAUT FROM ASTRONAUT_MISSION
    )

    OPEN ast_cursor
    FETCH NEXT FROM ast_cursor INTO @dni

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @name = name, @dob = dob, @phone = phone
        FROM EMPLOYEE
        WHERE DNIEMP = @dni

        SELECT @phd = PhD, @years = ResearchYears, @training = InTraining, @degreeA = degree_ast
        FROM ASTRONAUT
        WHERE DNIAST = @dni

        SET @age = DATEDIFF(YEAR, @dob, GETDATE())

        SET @list = @list +
            CAST(@dni AS CHAR(12)) +
            CAST(@name AS CHAR(25)) +
            CAST(@dob AS CHAR(12)) +
            'age: ' + CAST(@age AS CHAR(5)) + CHAR(10)

        SET @list = @list +
            'phd: ' + CASE WHEN @phd = 1 THEN 'yes' ELSE 'no' END +
            SPACE(10) +
            'years exp: ' + CAST(@years AS CHAR(5)) +
            SPACE(5) +
            'period training: ' + CASE WHEN @training = 1 THEN 'yes' ELSE 'no' END + CHAR(10)

        SET @list = @list +
            CAST(@degreeA AS CHAR(25)) +
            'phone: ' + @phone + CHAR(10) + CHAR(10)

        FETCH NEXT FROM ast_cursor INTO @dni
    END

    CLOSE ast_cursor
    DEALLOCATE ast_cursor

    SET @list = @list + 'SCIENTIST' + CHAR(10)
    SET @list = @list + '------------------------------------------------------------------' + CHAR(10)

    DECLARE sci_cursor CURSOR FOR
    SELECT DNISCI
    FROM SCIENTIST
    WHERE DNISCI NOT IN (
        SELECT DNISCI FROM SCIENTIST_MISSION
    )

    OPEN sci_cursor
    FETCH NEXT FROM sci_cursor INTO @dni

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SELECT @name = name, @dob = dob
        FROM EMPLOYEE
        WHERE DNIEMP = @dni

        SELECT @degreeS = degree_sc
        FROM SCIENTIST
        WHERE DNISCI = @dni

        SET @age = DATEDIFF(YEAR, @dob, GETDATE())

        SET @list = @list +
            CAST(@dni AS CHAR(12)) +
            CAST(@name AS CHAR(25)) +
            CAST(@dob AS CHAR(12)) +
            'age: ' + CAST(@age AS CHAR(5)) + CHAR(10)

        SET @list = @list +
            CAST(@degreeS AS CHAR(30)) + CHAR(10) + CHAR(10)

        FETCH NEXT FROM sci_cursor INTO @dni
    END

    CLOSE sci_cursor
    DEALLOCATE sci_cursor

    PRINT @list
END

--EXEC NON_PARTICIPANTS;