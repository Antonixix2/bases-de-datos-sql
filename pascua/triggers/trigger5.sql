CREATE OR ALTER TRIGGER TRIG_EXPERIMENT_PLANNED
ON EXPERIMENT_MISSION
AFTER INSERT
AS
BEGIN
    DECLARE @mission INT
    DECLARE @exp VARCHAR(10)

    DECLARE exp_cursor CURSOR FOR
    SELECT IDMISSION, IDEXPERIMENT
    FROM inserted

    OPEN exp_cursor
    FETCH NEXT FROM exp_cursor INTO @mission, @exp

    WHILE @@FETCH_STATUS = 0
    BEGIN
        UPDATE EXPERIMENT_MISSION
        SET status = 'planned'
        WHERE IDMISSION = @mission
          AND IDEXPERIMENT = @exp

        FETCH NEXT FROM exp_cursor INTO @mission, @exp
    END

    CLOSE exp_cursor
    DEALLOCATE exp_cursor
END

--pruebas
--INSERT INTO EXPERIMENT_MISSION VALUES
--(1,'E004',NULL,NULL,NULL,NULL);

-- ¿No se puede hacer con un default planned?