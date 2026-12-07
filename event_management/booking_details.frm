TYPE=VIEW
query=select `e`.`event_id` AS `event_id`,`e`.`customer_id` AS `user_id`,`e`.`event_name` AS `event_name`,`e`.`event_date` AS `event_date`,`e`.`event_time` AS `event_time`,`v`.`venue_name` AS `venue_name`,`t`.`theme_name` AS `theme_name`,`e`.`status` AS `status`,`s`.`service_name` AS `service_name`,`s`.`rate` AS `rate` from ((((`event_management`.`events` `e` left join `event_management`.`venues` `v` on(`e`.`venue_id` = `v`.`venue_id`)) left join `event_management`.`themes` `t` on(`e`.`theme_id` = `t`.`theme_id`)) left join `event_management`.`event_services` `es` on(`e`.`event_id` = `es`.`event_id`)) left join `event_management`.`services` `s` on(`es`.`service_id` = `s`.`service_id`))
md5=d1446f6655f8b2716d4229097cb841d6
updatable=0
algorithm=0
definer_user=root
definer_host=localhost
suid=1
with_check_option=0
timestamp=0001764039707139218
create-version=2
source=SELECT `e`.`event_id` AS `event_id`, `e`.`customer_id` AS `user_id`, `e`.`event_name` AS `event_name`, `e`.`event_date` AS `event_date`, `e`.`event_time` AS `event_time`, `v`.`venue_name` AS `venue_name`, `t`.`theme_name` AS `theme_name`, `e`.`status` AS `status`, `s`.`service_name` AS `service_name`, `s`.`rate` AS `rate` FROM ((((`events` `e` left join `venues` `v` on(`e`.`venue_id` = `v`.`venue_id`)) left join `themes` `t` on(`e`.`theme_id` = `t`.`theme_id`)) left join `event_services` `es` on(`e`.`event_id` = `es`.`event_id`)) left join `services` `s` on(`es`.`service_id` = `s`.`service_id`))
client_cs_name=utf8mb4
connection_cl_name=utf8mb4_general_ci
view_body_utf8=select `e`.`event_id` AS `event_id`,`e`.`customer_id` AS `user_id`,`e`.`event_name` AS `event_name`,`e`.`event_date` AS `event_date`,`e`.`event_time` AS `event_time`,`v`.`venue_name` AS `venue_name`,`t`.`theme_name` AS `theme_name`,`e`.`status` AS `status`,`s`.`service_name` AS `service_name`,`s`.`rate` AS `rate` from ((((`event_management`.`events` `e` left join `event_management`.`venues` `v` on(`e`.`venue_id` = `v`.`venue_id`)) left join `event_management`.`themes` `t` on(`e`.`theme_id` = `t`.`theme_id`)) left join `event_management`.`event_services` `es` on(`e`.`event_id` = `es`.`event_id`)) left join `event_management`.`services` `s` on(`es`.`service_id` = `s`.`service_id`))
mariadb-version=100432
