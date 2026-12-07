TYPE=VIEW
query=select `bd`.`event_id` AS `event_id`,`bd`.`user_id` AS `user_id`,`bd`.`event_name` AS `event_name`,`bd`.`event_date` AS `event_date`,`bd`.`event_time` AS `event_time`,`bd`.`venue_name` AS `venue_name`,`bd`.`theme_name` AS `theme_name`,`bd`.`status` AS `status`,`bd`.`service_name` AS `service_name`,`bd`.`rate` AS `rate`,`ec`.`catering_id` AS `catering_id` from (`event_management`.`booking_details` `bd` join `event_management`.`event_catering` `ec` on(`bd`.`event_id` = `ec`.`event_id`))
md5=b4979a39f0983ec6da1e7d94d30acff6
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=1
with_check_option=0
timestamp=0001764039707165765
create-version=2
source=SELECT `bd`.`event_id` AS `event_id`, `bd`.`user_id` AS `user_id`, `bd`.`event_name` AS `event_name`, `bd`.`event_date` AS `event_date`, `bd`.`event_time` AS `event_time`, `bd`.`venue_name` AS `venue_name`, `bd`.`theme_name` AS `theme_name`, `bd`.`status` AS `status`, `bd`.`service_name` AS `service_name`, `bd`.`rate` AS `rate`, `ec`.`catering_id` AS `catering_id` FROM (`booking_details` `bd` join `event_catering` `ec` on(`bd`.`event_id` = `ec`.`event_id`))
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_general_ci
view_body_utf8=select `bd`.`event_id` AS `event_id`,`bd`.`user_id` AS `user_id`,`bd`.`event_name` AS `event_name`,`bd`.`event_date` AS `event_date`,`bd`.`event_time` AS `event_time`,`bd`.`venue_name` AS `venue_name`,`bd`.`theme_name` AS `theme_name`,`bd`.`status` AS `status`,`bd`.`service_name` AS `service_name`,`bd`.`rate` AS `rate`,`ec`.`catering_id` AS `catering_id` from (`event_management`.`booking_details` `bd` join `event_management`.`event_catering` `ec` on(`bd`.`event_id` = `ec`.`event_id`))
mariadb-version=100432
