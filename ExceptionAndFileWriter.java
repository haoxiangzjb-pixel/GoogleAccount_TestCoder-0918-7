import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionAndFileWriter {
    public static void main(String[] args) {
        try {
            // Lançando uma exceção de exemplo
            throw new IllegalArgumentException("Esta é uma exceção de exemplo!");
        } catch (IllegalArgumentException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            String fileName = generateRandomFileName();
            
            // Escrevendo a mensagem da exceção em um arquivo
            try (FileWriter writer = new FileWriter(fileName)) {
                writer.write("Exceção capturada: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                
                // Escrevendo o stack trace da exceção no arquivo
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.err.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
    
    private static String generateRandomFileName() {
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder sb = new StringBuilder();
        Random random = new Random();
        
        // Gerando um nome com 10 caracteres aleatórios
        for (int i = 0; i < 10; i++) {
            int index = random.nextInt(characters.length());
            sb.append(characters.charAt(index));
        }
        
        return sb.toString() + ".txt";
    }
}