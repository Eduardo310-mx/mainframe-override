-- search the databases between two periods of time
SELECT * FROM forum_posts WHERE date BETWEEN '2048-04-01' AND '2048-04-30';
-- Once the username is found, their first and last name are taken.
SELECT * FROM forum_accounts WHERE username = 'smart-money-44';
--Find all other accounts with the same last name.
SELECT * FROM forum_accounts WHERE last_name = 'Steele';
            --sharp-engine-57	Andrew	Steele
            --stinky-tofu-98	Kevin	Steele
            --smart-money-44	Brad	Steele
SELECT * FROM emptystack_accounts WHERE last_name = 'Steele';
            --triple-cart-38	password456	Andrew	Steele **
            --lance-main-11	    password789	Lance	Steele
--Find the message in emptystack_messages that mentions a project involving self-driving taxis.
SELECT * FROM emptystack_messages WHERE body ILIKE '%self-driving taxis%'
    OR body ILIKE '%self%' OR body ILIKE '%driving%' OR body ILIKE '%Taxis%'
    OR body ILIKE '%taxis%' OR body ILIKE '%Taxi%' OR body ILIKE '%taxi%';
            -- LidWj	your-boss-99	triple-cart-38	Project TAXI	Deploy Project TAXI by end of week. We need this out ASAP.
--Get the credentials for the admin account from emptystack_accounts.
SELECT * FROM emptystack_accounts WHERE  username = 'your-boss-99';
            --username       password        first_name   last_name
            --your-boss-99	notagaincarter	Skylar	      Singer
--Get the ID of the project from emptystack_projects.
SELECT * FROM emptystack_projects WHERE code ILIKE '%TAXI%' or code ILIKE '%taxi%' ;
--id         code
--DczE0v2b	TAXI
