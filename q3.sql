DELIMITER $$
CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE subscriber_count INT;
    
    SELECT COUNT(*) INTO subscriber_count FROM Subscribers WHERE SubscriberName = subName;
    
    IF subscriber_count = 0 THEN
        INSERT INTO Subscribers (SubscriberName, SubscriptionDate) VALUES (subName, CURDATE());
    END IF;
END$$
DELIMITER ;
