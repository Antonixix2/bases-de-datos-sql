CREATE OR ALTER TRIGGER TRIG_EXPERIMENT_STARTED
ON EXPERIMENT_MISSION
AFTER UPDATE
AS
BEGIN
    DECLARE @mission INT
    DECLARE @exp VARCHAR(10)
    DECLARE @start DATE

    DECLARE exp_cursor CURSOR FOR
    SELECT IDMISSION, IDEXPERIMENT, startdate
    FROM inserted

    OPEN exp_cursor
    FETCH NEXT FROM exp_cursor INTO @mission, @exp, @start

    WHILE @@FETCH_STATUS = 0
    BEGIN
        
        IF @start IS NOT NULL
        BEGIN
            UPDATE EXPERIMENT_MISSION
            SET status = 'in progress'
            WHERE IDMISSION = @mission
              AND IDEXPERIMENT = @exp
        END

        FETCH NEXT FROM exp_cursor INTO @mission, @exp, @start
    END

    CLOSE exp_cursor
    DEALLOCATE exp_cursor
END

--prueba
--UPDATE EXPERIMENT_MISSION
--SET startdate = '2025-02-05'
--WHERE IDMISSION = 1 AND IDEXPERIMENT = 'E001';