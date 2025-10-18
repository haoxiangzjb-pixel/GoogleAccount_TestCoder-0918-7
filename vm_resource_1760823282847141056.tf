resource "yandex_compute_instance" "vm-1" {
  name        = "test-vm"
  platform_id = "standard-v1"
  zone        = "ru-central1-a"

  resources {
    cores  = 2
    memory = 4
  }

  boot_disk {
    initialize_params {
      image_id = "fd8rc5df08kdnvm5nkvl" # Это пример ID образа, может потребоваться обновление
    }
  }

  network_interface {
    subnet_id = "your-subnet-id" # Замените на реальный ID подсети
    nat       = true
  }
}