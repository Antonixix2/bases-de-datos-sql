CREATE OR ALTER TRIGGER TRIG_SCIENTIST_MISSION
ON SCIENTIST_MISSION
AFTER INSERT
AS
BEGIN
    DECLARE @dni CHAR(10)
    DECLARE @mission INT

    DECLARE sci_cursor CURSOR FOR
    SELECT DNISCI, IDMISSION
    FROM inserted

    OPEN sci_cursor
    FETCH NEXT FROM sci_cursor INTO @dni, @mission

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- 5sci por mision
        IF (
            SELECT COUNT(*)
            FROM SCIENTIST_MISSION
            WHERE IDMISSION = @mission
        ) > 5
        BEGIN
            print'There are already 5 scientists assigned to the mission'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- 1 lider por mision
        IF (
            SELECT COUNT(*)
            FROM MISSION
            WHERE IDMISSION = @mission
              AND scileaderid IN (
                    SELECT DNISCI
                    FROM SCIENTIST_MISSION
                    WHERE IDMISSION = @mission
              )
        ) > 1
        BEGIN
            print'There is already a lead scientist assigned to the mission'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- 3. Científico no puede estar en otra misión sin terminar
        IF EXISTS (
            SELECT 1
            FROM SCIENTIST_MISSION
            WHERE DNISCI = @dni
              AND IDMISSION IN (
                    SELECT IDMISSION
                    FROM MISSION
                    WHERE enddate IS NULL
              )
              AND IDMISSION <> @mission
        )
        BEGIN
            print'The scientist is working in a mission now'
            ROLLBACK TRANSACTION
            RETURN
        END

        FETCH NEXT FROM sci_cursor INTO @dni, @mission
    END

    CLOSE sci_cursor
    DEALLOCATE sci_cursor
END;

--pruebas
--mas de 5 en una mision salta
--INSERT INTO SCIENTIST_MISSION VALUES
--('000000025Y',1),
--('000000026Z',1),
--('000000027A',1),
--('000000028B',1);
--cientifico en 2 misiones activas salta
--INSERT INTO SCIENTIST_MISSION VALUES
--('000000021U',3);