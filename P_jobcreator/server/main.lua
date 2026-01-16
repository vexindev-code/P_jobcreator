ESX = exports['es_extended']:getSharedObject()
P_Points = {} -- Cache for points
P_Radials = {} -- Cache for radial items

-- Initialize Database
MySQL.ready(function()
    MySQL.query([[
        CREATE TABLE IF NOT EXISTS `p_job_points` (
          `id` int(11) NOT NULL AUTO_INCREMENT,
          `job` varchar(50) NOT NULL,
          `type` varchar(50) NOT NULL,
          `coords` longtext NOT NULL,
          `data` longtext DEFAULT NULL,
          PRIMARY KEY (`id`),
          KEY `job_idx` (`job`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]])

    MySQL.query([[
        CREATE TABLE IF NOT EXISTS `p_job_radials` (
          `id` int(11) NOT NULL AUTO_INCREMENT,
          `job` varchar(50) NOT NULL,
          `label` varchar(50) NOT NULL,
          `icon` varchar(50) NOT NULL,
          `event` varchar(100) NOT NULL,
          `type` varchar(20) NOT NULL,
          `min_grade` int(11) DEFAULT 0,
          `require_duty` boolean DEFAULT false,
          PRIMARY KEY (`id`),
          KEY `job_idx` (`job`)
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]])
    print('^2[P_JobCreator] ^7Database tables initialized.')
end)
