TYPE=VIEW
query=select `cbd`.`event_id` AS `event_id`,`cbd`.`user_id` AS `user_id`,`cbd`.`event_name` AS `event_name`,`cbd`.`event_date` AS `event_date`,`cbd`.`venue_name` AS `venue_name`,`u`.`email` AS `customer_name`,`cm`.`id` AS `menu_id`,`cm`.`menu_name` AS `menu_name`,`cm`.`price` AS `price` from ((`event_management`.`catering_booking_details` `cbd` join `event_management`.`users` `u` on(`cbd`.`user_id` = `u`.`user_id`)) join `event_management`.`catering_menus` `cm` on(`cm`.`catering_id` = `cbd`.`catering_id`)) where `cm`.`catering_id` = `cbd`.`catering_id` order by `cbd`.`event_date` desc
md5=2cd7b14123896cd6be88f881b9e371c1
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=1
with_check_option=0
timestamp=0001764039707188141
create-version=2
source=SELECT `cbd`.`event_id` AS `event_id`, `cbd`.`user_id` AS `user_id`, `cbd`.`event_name` AS `event_name`, `cbd`.`event_date` AS `event_date`, `cbd`.`venue_name` AS `venue_name`, `u`.`email` AS `customer_name`, `cm`.`id` AS `menu_id`, `cm`.`menu_name` AS `menu_name`, `cm`.`price` AS `price` FROM ((`catering_booking_details` `cbd` join `users` `u` on(`cbd`.`user_id` = `u`.`user_id`)) join `catering_menus` `cm` on(`cm`.`catering_id` = `cbd`.`catering_id`)) WHERE `cm`.`catering_id` = `cbd`.`catering_id` ORDER BY `cbd`.`event_date` DESC
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_general_ci
view_body_utf8=select `cbd`.`event_id` AS `event_id`,`cbd`.`user_id` AS `user_id`,`cbd`.`event_name` AS `event_name`,`cbd`.`event_date` AS `event_date`,`cbd`.`venue_name` AS `venue_name`,`u`.`email` AS `customer_name`,`cm`.`id` AS `menu_id`,`cm`.`menu_name` AS `menu_name`,`cm`.`price` AS `price` from ((`event_management`.`catering_booking_details` `cbd` join `event_management`.`users` `u` on(`cbd`.`user_id` = `u`.`user_id`)) join `event_management`.`catering_menus` `cm` on(`cm`.`catering_id` = `cbd`.`catering_id`)) where `cm`.`catering_id` = `cbd`.`catering_id` order by `cbd`.`event_date` desc
mariadb-version=100432
