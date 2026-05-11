class Puppet:
    """
    Класс Puppet для настройки сетевых параметров.
    
    Позволяет конфигурировать IP-адрес, маску подсети, шлюз и DNS-серверы.
    """
    
    def __init__(self, interface: str = "eth0"):
        """
        Инициализация Puppet для настройки сети.
        
        :param interface: Сетевой интерфейс для настройки (по умолчанию eth0)
        """
        self.interface = interface
        self.ip_address = None
        self.netmask = None
        self.gateway = None
        self.dns_servers = []
    
    def set_ip(self, ip_address: str, netmask: str = "255.255.255.0") -> 'Puppet':
        """
        Установка IP-адреса и маски подсети.
        
        :param ip_address: IP-адрес (например, "192.168.1.100")
        :param netmask: Маска подсети (по умолчанию "255.255.255.0")
        :return: self для цепочки вызовов
        """
        self.ip_address = ip_address
        self.netmask = netmask
        return self
    
    def set_gateway(self, gateway: str) -> 'Puppet':
        """
        Установка шлюза по умолчанию.
        
        :param gateway: IP-адрес шлюза (например, "192.168.1.1")
        :return: self для цепочки вызовов
        """
        self.gateway = gateway
        return self
    
    def set_dns(self, dns_servers: list) -> 'Puppet':
        """
        Установка DNS-серверов.
        
        :param dns_servers: Список IP-адресов DNS-серверов
        :return: self для цепочки вызовов
        """
        self.dns_servers = dns_servers
        return self
    
    def add_dns(self, dns_server: str) -> 'Puppet':
        """
        Добавление DNS-сервера в список.
        
        :param dns_server: IP-адрес DNS-сервера
        :return: self для цепочки вызовов
        """
        self.dns_servers.append(dns_server)
        return self
    
    def apply(self) -> dict:
        """
        Применение настроек сети (симуляция).
        
        :return: Словарь с применёнными настройками
        """
        config = {
            "interface": self.interface,
            "ip_address": self.ip_address,
            "netmask": self.netmask,
            "gateway": self.gateway,
            "dns_servers": self.dns_servers,
            "status": "applied"
        }
        print(f"Настройки сети применены для интерфейса {self.interface}:")
        print(f"  IP: {self.ip_address}/{self.netmask}")
        print(f"  Шлюз: {self.gateway}")
        print(f"  DNS: {', '.join(self.dns_servers) if self.dns_servers else 'не настроен'}")
        return config
    
    def reset(self) -> 'Puppet':
        """
        Сброс всех настроек к значениям по умолчанию.
        
        :return: self для цепочки вызовов
        """
        self.ip_address = None
        self.netmask = None
        self.gateway = None
        self.dns_servers = []
        return self
    
    def __repr__(self) -> str:
        return (f"Puppet(interface='{self.interface}', "
                f"ip='{self.ip_address}', gateway='{self.gateway}', "
                f"dns={self.dns_servers})")


# Пример использования
if __name__ == "__main__":
    puppet = Puppet("eth0")
    puppet.set_ip("192.168.1.100", "255.255.255.0") \
          .set_gateway("192.168.1.1") \
          .set_dns(["8.8.8.8", "8.8.4.4"]) \
          .apply()
