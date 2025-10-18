<?php

class Car {
    private $brand;
    private $model;
    private $year;
    private $isRunning;

    public function __construct($brand = 'Unknown', $model = 'Unknown', $year = 0) {
        $this->brand = $brand;
        $this->model = $model;
        $this->year = $year;
        $this->isRunning = false;
    }

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "The {$this->year} {$this->brand} {$this->model} has started.\n";
        } else {
            echo "The car is already running.\n";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The {$this->year} {$this->brand} {$this->model} has stopped.\n";
        } else {
            echo "The car is already stopped.\n";
        }
    }

    public function getStatus() {
        return $this->isRunning ? 'running' : 'stopped';
    }
}