import java.io.FileWriter;
import java.io.IOException;
import java.util.UUID;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Simula uma operação que lança uma exceção
            throw new RuntimeException("Exceção simulada para demonstração");
        } catch (RuntimeException e) {
            // Captura a exceção
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gera um nome de arquivo aleatório
            String randomFileName = "arquivo_" + UUID.randomUUID().toString() + ".txt";
            
            // Salva informações sobre a exceção em um arquivo
            try (FileWriter writer = new FileWriter(randomFileName)) {
                writer.write("Exceção capturada: " + e.getClass().getSimpleName() + "\n");
                writer.write("Mensagem: " + e.getMessage() + "\n");
                writer.write("Data/Hora: " + new java.util.Date() + "\n");
                
                System.out.println("Exceção salva no arquivo: " + randomFileName);
            } catch (IOException ioException) {
                System.err.println("Erro ao salvar o arquivo: " + ioException.getMessage());
            }
        }
    }
}