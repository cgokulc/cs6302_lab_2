DELIMITER $$
CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE sname VARCHAR(100);
    DECLARE done INT DEFAULT FALSE;
    DECLARE cur_subscribers CURSOR FOR SELECT SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur_subscribers;

    read_loop: LOOP
        FETCH cur_subscribers INTO sname;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT sname;
    END LOOP;

    CLOSE cur_subscribers;
END$$
DELIMITER ;
