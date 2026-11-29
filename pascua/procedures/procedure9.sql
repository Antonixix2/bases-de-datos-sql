CREATE OR ALTER PROCEDURE EXPERIMENTS_MISSIONS
AS
BEGIN
    DECLARE @idexp VARCHAR(10)
    DECLARE @name VARCHAR(100)
    DECLARE @field VARCHAR(100)
    DECLARE @desc VARCHAR(300)

    DECLARE @mission INT
    DECLARE @mname VARCHAR(200)
    DECLARE @start DATE
    DECLARE @end DATE
    DECLARE @status VARCHAR(20)
    DECLARE @result VARCHAR(300)

    DECLARE @list VARCHAR(MAX) = ''

    DECLARE exp_cursor CURSOR FOR
    SELECT IDEXPERIMENT, name, field, description
    FROM EXPERIMENT

    OPEN exp_cursor
    FETCH NEXT FROM exp_cursor INTO @idexp, @name, @field, @desc

    WHILE @@FETCH_STATUS = 0
    BEGIN
        SET @list = @list + '....................................................................' + CHAR(10)
        SET @list = @list +
            'Id: ' + CAST(@idexp AS CHAR(10)) +
            'Name: ' + CAST(@name AS CHAR(25)) +
            'Field: ' + CAST(@field AS CHAR(20)) + CHAR(10)

        SET @list = @list + 'Desc: ' + @desc + CHAR(10)
        SET @list = @list + '....................................................................' + CHAR(10) + CHAR(10)

        DECLARE mission_cursor CURSOR FOR
        SELECT IDMISSION, startdate, enddate, status, result
        FROM EXPERIMENT_MISSION
        WHERE IDEXPERIMENT = @idexp

        OPEN mission_cursor
        FETCH NEXT FROM mission_cursor INTO @mission, @start, @end, @status, @result

        WHILE @@FETCH_STATUS = 0
        BEGIN
            SELECT @mname = description
            FROM MISSION
            WHERE IDMISSION = @mission

            SET @list = @list + CHAR(9) +
                CAST(@mname AS CHAR(25)) +
                'Start Exp: ' + CAST(@start AS CHAR(12)) +
                'Finish Exp: ' + CAST(ISNULL(CONVERT(VARCHAR,@end),'NULL') AS CHAR(12)) +
                CAST(@status AS CHAR(15)) + CHAR(10)

            SET @list = @list + CHAR(9) + 'Result: ' + ISNULL(@result,'NULL') + CHAR(10) + CHAR(10)

            FETCH NEXT FROM mission_cursor INTO @mission, @start, @end, @status, @result
        END

        CLOSE mission_cursor
        DEALLOCATE mission_cursor

        FETCH NEXT FROM exp_cursor INTO @idexp, @name, @field, @desc
    END

    CLOSE exp_cursor
    DEALLOCATE exp_cursor

    PRINT @list
END

--EXEC EXPERIMENTS_MISSIONS;