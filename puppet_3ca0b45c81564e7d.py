class Puppet:
    """Класс для настройки сети."""

    def __init__(self):
        self.ip_address = None
        self.netmask = None
        self.gateway = None
        self.dns_servers = []

    def set_ip(self, ip_address, netmask="255.255.255.0"):
        """Установить IP-адрес и маску подсети."""
        self.ip_address = ip_address
        self.netmask = netmask
        return self

    def set_gateway(self, gateway):
        """Установить шлюз по умолчанию."""
        self.gateway = gateway
        return self

    def set_dns(self, dns_servers):
        """Установить список DNS-серверов."""
        if isinstance(dns_servers, str):
            self.dns_servers = [dns_servers]
        else:
            self.dns_servers = list(dns_servers)
        return self

    def add_dns(self, dns_server):
        """Добавить DNS-сервер к списку."""
        self.dns_servers.append(dns_server)
        return self

    def apply(self):
        """Применить сетевые настройки (симуляция)."""
        config = {
            "ip": self.ip_address,
            "netmask": self.netmask,
            "gateway": self.gateway,
            "dns": self.dns_servers
        }
        print(f"Применение настроек сети: {config}")
        return config

    def reset(self):
        """Сбросить все настройки к значениям по умолчанию."""
        self.ip_address = None
        self.netmask = None
        self.gateway = None
        self.dns_servers = []
        return self

    def __str__(self):
        return f"Puppet(ip={self.ip_address}, gateway={self.gateway}, dns={self.dns_servers})"


if __name__ == "__main__":
    # Пример использования
    puppet = Puppet()
    puppet.set_ip("192.168.1.100", "255.255.255.0") \
          .set_gateway("192.168.1.1") \
          .set_dns(["8.8.8.8", "8.8.4.4"]) \
          .apply()
