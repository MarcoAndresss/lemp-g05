<?php

return new PDO(
    'mysql:host=172.17.138.144;port=3306;dbname=lemp_g05;charset=utf8mb4',
    'app_g05',
    '<CLAVE>',
    [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        PDO::ATTR_EMULATE_PREPARES => false
    ]
);
