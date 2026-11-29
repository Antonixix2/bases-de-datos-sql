CREATE OR ALTER TRIGGER NEW_MISSION
ON MISSION
AFTER INSERT
AS
BEGIN
    DECLARE @spacecraft INT
    DECLARE @mission INT

    DECLARE mission_cursor CURSOR FOR
    SELECT spacecraftid, IDMISSION
    FROM inserted

    OPEN mission_cursor
    FETCH NEXT FROM mission_cursor INTO @spacecraft, @mission

    WHILE @@FETCH_STATUS = 0
    BEGIN
        
        IF EXISTS (
            SELECT 1
            FROM MISSION
            WHERE spacecraftid = @spacecraft
              AND enddate IS NULL
              AND IDMISSION <> @mission
        )
        BEGIN
            print 'The spacecraft selected is not available'
            ROLLBACK TRANSACTION
            RETURN
        END

        FETCH NEXT FROM mission_cursor INTO @spacecraft, @mission
    END

    CLOSE mission_cursor
    DEALLOCATE mission_cursor
END

--pruebas
--salta
--INSERT INTO MISSION VALUES
--(4,'2025-02-01','Test Mission','2025-03-01',NULL,NULL,1,'000000021U');
--funciona
--INSERT INTO MISSION VALUES
--(5,'2025-02-01','Valid Mission','2025-03-01',NULL,NULL,4,'000000022V');
