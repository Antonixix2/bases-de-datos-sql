CREATE OR ALTER TRIGGER TRIG_ASTRONAUT_MISSION
ON ASTRONAUT_MISSION
AFTER INSERT
AS
BEGIN
    DECLARE @dni CHAR(10)
    DECLARE @mission INT
    DECLARE @rol VARCHAR(50)

    DECLARE ast_cursor CURSOR FOR
    SELECT IDASTRONAUT, IDMISSION, rol
    FROM inserted

    OPEN ast_cursor
    FETCH NEXT FROM ast_cursor INTO @dni, @mission, @rol

    WHILE @@FETCH_STATUS = 0
    BEGIN
        -- comprobar dni
        IF NOT EXISTS (
            SELECT 1
            FROM ASTRONAUT
            WHERE DNIAST = @dni
        )
        BEGIN
            print'The dni inserted is not correct'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- phd sin entrenar y menos de 3 missions
        IF EXISTS (
            SELECT 1
            FROM ASTRONAUT
            WHERE DNIAST = @dni
              AND (PhD = 0 OR ResearchYears < 3 OR InTraining = 1)
        )
        BEGIN
            print'The astronaut does not meet the requirements to participate in it'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- que la mision no este acabada
        IF EXISTS (
            SELECT 1
            FROM MISSION
            WHERE IDMISSION = @mission
              AND enddate IS NOT NULL
        )
        BEGIN
            print'The mission is already finished'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- 1 piloto y 1 copiloto solo
        IF @rol = 'pilot'
        BEGIN
            IF (
                SELECT COUNT(*)
                FROM ASTRONAUT_MISSION
                WHERE IDMISSION = @mission
                  AND rol = 'pilot'
            ) > 1
            BEGIN
                print'It is not possible to insert another pilot'
                ROLLBACK TRANSACTION
                RETURN
            END

            IF EXISTS (
                SELECT 1
                FROM ASTRONAUT_MISSION
                WHERE IDMISSION = @mission
                  AND rol = 'backup'
                  AND IDASTRONAUT = @dni
            )
            BEGIN
                print'It is not possible to insert another pilot'
                ROLLBACK TRANSACTION
                RETURN
            END
        END

        IF @rol = 'backup'
        BEGIN
            IF (
                SELECT COUNT(*)
                FROM ASTRONAUT_MISSION
                WHERE IDMISSION = @mission
                  AND rol = 'backup'
            ) > 1
            BEGIN
                print'It is not possible to insert another pilot'
                ROLLBACK TRANSACTION
                RETURN
            END

            IF EXISTS (
                SELECT 1
                FROM ASTRONAUT_MISSION
                WHERE IDMISSION = @mission
                  AND rol = 'pilot'
                  AND IDASTRONAUT = @dni
            )
            BEGIN
                print'It is not possible to insert another pilot'
                ROLLBACK TRANSACTION
                RETURN
            END
        END

        -- max 3 mis
        IF (
            SELECT COUNT(*)
            FROM ASTRONAUT_MISSION
            WHERE IDASTRONAUT = @dni
        ) > 3
        BEGIN
            print'The astronaut has already participated in 3 missions'
            ROLLBACK TRANSACTION
            RETURN
        END

        -- max 6 ast
        IF (
            SELECT COUNT(*)
            FROM ASTRONAUT_MISSION
            WHERE IDMISSION = @mission
        ) > 6
        BEGIN
            RAISERROR('There are already 6 astronauts selected',16,1)
            ROLLBACK TRANSACTION
            RETURN
        END

        -- que no este en otra mision no finalizada
        IF EXISTS (
            SELECT 1
            FROM ASTRONAUT_MISSION
            WHERE IDASTRONAUT = @dni
              AND IDMISSION IN (
                    SELECT IDMISSION
                    FROM MISSION
                    WHERE enddate IS NULL
              )
              AND IDMISSION <> @mission
        )
        BEGIN
            print'The astronaut selected is working in a mission now'
            ROLLBACK TRANSACTION
            RETURN
        END

        FETCH NEXT FROM ast_cursor INTO @dni, @mission, @rol
    END

    CLOSE ast_cursor
    DEALLOCATE ast_cursor
END;

--pruebas
--INSERT INTO ASTRONAUT_MISSION VALUES ('000000005E',1,'engineer');