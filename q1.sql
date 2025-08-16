DELIMITER $$
CREATE PROCEDURE ListAllSubscribers()
BEGIN
    DECLARE sub_name VARCHAR(100);
    DECLARE done INT DEFAULT FALSE;
    DECLARE cur_subscribers CURSOR FOR SELECT SubscriberName FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur_subscribers;

    read_loop: LOOP
        FETCH cur_subscribers INTO sub_name;
        IF done THEN
            LEAVE read_loop;
        END IF;
        SELECT sub_name;
    END LOOP;

    CLOSE cur_subscribers;
END$$
DELIMITER ;
