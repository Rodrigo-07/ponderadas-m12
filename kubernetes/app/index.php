<?php
echo "<h1>PHP App</h1>";
echo "<p>Pod: " . gethostname() . "</p>";
echo "<p>Time: " . date('H:i:s') . "</p>";

if (isset($_GET['load'])) {
    $load_seconds = intval($_GET['load']);
    echo "<p>🔥 Generating CPU load for {$load_seconds} seconds...</p>";
    
    $start_time = time();
    $end_time = $start_time + $load_seconds;
    
    while (time() < $end_time) {
        for ($i = 0; $i < 100000; $i++) {
            $result = sqrt($i) * sin($i) * cos($i);
        }
        usleep(10000);
    }
    
    echo "<p>✅ CPU load test completed!</p>";
} else {
    echo "<p><a href='?load=10'>Start CPU Load Test (10s)</a></p>";
    echo "<p><a href='?load=30'>Start CPU Load Test (30s)</a></p>";
}

echo "<p>CPU Usage: " . sys_getloadavg()[0] . "</p>";
?>