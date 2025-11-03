import java.util.HashMap;
import java.util.Map;

public class Puppet {
    private Map<String, String> users;

    public Puppet() {
        this.users = new HashMap<>();
    }

    public void addUser(String username, String password) {
        users.put(username, password);
    }

    public boolean removeUser(String username) {
        if (users.containsKey(username)) {
            users.remove(username);
            return true;
        }
        return false;
    }

    public boolean authenticate(String username, String password) {
        return users.containsKey(username) && users.get(username).equals(password);
    }

    public boolean userExists(String username) {
        return users.containsKey(username);
    }

    public void changePassword(String username, String newPassword) {
        if (users.containsKey(username)) {
            users.put(username, newPassword);
        }
    }

    public static void main(String[] args) {
        // Ejemplo de uso
        Puppet puppet = new Puppet();
        puppet.addUser("admin", "secret123");
        System.out.println("Usuario 'admin' agregado.");

        System.out.println("Autenticación de 'admin': " + puppet.authenticate("admin", "secret123"));

        puppet.changePassword("admin", "newSecret456");
        System.out.println("Contraseña cambiada para 'admin'.");

        System.out.println("Autenticación de 'admin' con nueva contraseña: " + puppet.authenticate("admin", "newSecret456"));

        System.out.println("Usuario 'admin' existe: " + puppet.userExists("admin"));

        System.out.println("Usuario 'nonexistent' existe: " + puppet.userExists("nonexistent"));

        System.out.println("Remover usuario 'admin': " + puppet.removeUser("admin"));
        System.out.println("Usuario 'admin' existe después de remover: " + puppet.userExists("admin"));
    }
}