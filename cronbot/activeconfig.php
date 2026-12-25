<?php

require_once dirname(__DIR__) . '/src/bootstrap.php';

return \SenXify\Cron\Jobs\ActiveconfigJob::run();
