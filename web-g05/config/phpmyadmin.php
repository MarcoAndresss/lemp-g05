<?php

$i = 1;

$cfg['Servers'][$i]['host'] = '172.17.138.144';
$cfg['Servers'][$i]['port'] = '3306';
$cfg['Servers'][$i]['auth_type'] = 'cookie';
$cfg['Servers'][$i]['AllowRoot'] = false;
$cfg['Servers'][$i]['AllowNoPassword'] = false;

$cfg['Servers'][$i]['AllowDeny']['order'] = 'explicit';
$cfg['Servers'][$i]['AllowDeny']['rules'] = [
    'allow admin_g05 from all'
];

$cfg['blowfish_secret'] = '<CLAVE>';
