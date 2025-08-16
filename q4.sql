DELIMITER $$
CREATE PROCEDURE SendWatchTimeReport()
BEGIN
    DECLARE sub_id INT;
    DECLARE done INT DEFAULT FALSE;
    DECLARE cur_subscribers CURSOR FOR 
        SELECT DISTINCT SubscriberID 
        FROM WatchHistory;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur_subscribers;

    read_loop: LOOP
        FETCH cur_subscribers INTO sub_id;
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        CALL GetWatchHistoryBySubscriber(sub_id);
    END LOOP;

    CLOSE cur_subscribers;
END$$
DELIMITER ;
