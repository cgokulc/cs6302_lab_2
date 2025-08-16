DELIMITER $$
CREATE PROCEDURE GetWatchHistoryBySubscriber(IN sub_id INT)
BEGIN
    SELECT 
        S.Title,
        H.WatchTime
    FROM 
        WatchHistory H
    JOIN 
        Shows S ON H.ShowID = S.ShowID
    WHERE 
        H.SubscriberID = sub_id;
END$$
DELIMITER ;
