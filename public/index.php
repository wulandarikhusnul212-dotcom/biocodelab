<?php
date_default_timezone_set('Asia/Makassar');
require '../app/helpers/functions.php';
$config=config();
$routes=require '../routes/web.php';
$url=parse_url($_SERVER['REQUEST_URI'],PHP_URL_PATH);
$base='/BioCodeLab/public';
$route=str_replace($base,'',$url);
if($route==''){$route='/';}
if(!isset($routes[$route])){http_response_code(404);exit('404 Not Found');}
$controllerName=$routes[$route]['controller'];$method=$routes[$route]['method'];
require "../app/controllers/{$controllerName}.php";
$controller=new $controllerName();$controller->$method();
