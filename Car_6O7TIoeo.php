<?php

class Car {
    private $brand;
    private $model;
    private $isRunning = false;

    public function __construct($brand = 'Unknown', $model = 'Unknown') {
        $this->brand = $brand;
        $this->model = $model;
    }

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "{$this->brand} {$this->model} engine started.\n";
        } else {
            echo "{$this->brand} {$this->model} engine is already running.\n";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "{$this->brand} {$this->model} engine stopped.\n";
        } else {
            echo "{$this->brand} {$this->model} engine is already off.\n";
        }
    }

    public function getStatus() {
        return $this->isRunning ? 'running' : 'stopped';
    }
}

?>