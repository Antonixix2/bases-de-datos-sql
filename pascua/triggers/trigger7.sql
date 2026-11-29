CREATE OR ALTER TRIGGER TRIG_EXPERIMENT_FINISHED
ON EXPERIMENT_MISSION
AFTER UPDATE
AS
BEGIN
    DECLARE @mission INT
    DECLARE @exp VARCHAR(10)
    DECLARE @end DATE
    DECLARE @result VARCHAR(300)

    DECLARE exp_cursor CURSOR FOR
    SELECT IDMISSION, IDEXPERIMENT, enddate, result
    FROM inserted

    OPEN exp_cursor
    FETCH NEXT FROM exp_cursor INTO @mission, @exp, @end, @result

    WHILE @@FETCH_STATUS = 0
    BEGIN
        
        IF @end IS NOT NULL AND @result IS NOT NULL
        BEGIN
            UPDATE EXPERIMENT_MISSION
            SET status = 'completed'
            WHERE IDMISSION = @mission
              AND IDEXPERIMENT = @exp
        END

        FETCH NEXT FROM exp_cursor INTO @mission, @exp, @end, @result
    END

    CLOSE exp_cursor
    DEALLOCATE exp_cursor
END

--prueba
--UPDATE EXPERIMENT_MISSION
--SET enddate = '2025-02-20',
--    result = 'Successful'
--WHERE IDMISSION = 1 AND IDEXPERIMENT = 'E001';