DELIMITER $$
CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE scount INT;
    
    SELECT COUNT(*) INTO scount FROM Subscribers WHERE SubscriberName = subName;
    
    IF scount = 0 THEN
        INSERT INTO Subscribers (SubscriberName, SubscriptionDate) VALUES (subName, CURDATE());
    END IF;
END$$
DELIMITER ;
