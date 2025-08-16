DELIMITER $$
CREATE PROCEDURE PrintAllSubscribersWatchHistory()
BEGIN
    DECLARE sub_id INT;
    DECLARE done INT DEFAULT FALSE;
    DECLARE cur_subscribers CURSOR FOR SELECT SubscriberID FROM Subscribers;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur_subscribers;

    read_loop: LOOP
        FETCH cur_subscribers INTO sub_id;
        IF done THEN
            LEAVE read_loop;
        END IF;
        
        -- You could add a check here to see if they have watched something before calling the procedure.
        -- SELECT COUNT(*) INTO has_history FROM WatchHistory WHERE SubscriberID = sub_id;
        -- IF has_history > 0 THEN
            CALL GetWatchHistoryBySubscriber(sub_id);
        -- END IF;
    END LOOP;

    CLOSE cur_subscribers;
END$$
DELIMITER ;
