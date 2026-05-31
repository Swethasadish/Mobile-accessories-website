<?php
session_start();
session_destroy();
header("Location: http://localhost:8080/mobile_accessories/logi.html");
exit();
?>