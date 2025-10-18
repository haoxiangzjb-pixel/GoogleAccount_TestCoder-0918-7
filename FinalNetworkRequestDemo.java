import java.io.File;
import java.io.FileWriter;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.UUID;

public class FinalNetworkRequestDemo {
    public static void main(String[] args) {
        try {
            System.out.println("发起网络请求...");
            
            // Create HTTP client
            HttpClient client = HttpClient.newHttpClient();
            
            // Create request to a public JSON API
            HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create("https://jsonplaceholder.typicode.com/posts/1"))
                .timeout(Duration.ofSeconds(10))
                .header("Accept", "application/json")
                .GET()
                .build();
            
            // Send request and get response
            HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());
            String responseBody = response.body();
            
            System.out.println("请求成功，响应长度: " + responseBody.length() + " 字符");
            
            // Generate random filename with .kt extension
            String randomFileName = "Response_" + UUID.randomUUID().toString() + ".kt";
            File file = new File(randomFileName);
            
            // Write the response to the randomly named .kt file
            try (FileWriter writer = new FileWriter(file)) {
                writer.write("// 网络请求响应内容\n");
                writer.write("val responseContent = \"\"\"\n");
                writer.write(responseBody);
                writer.write("\n\"\"\"");
            }
            
            System.out.println("响应内容已保存到文件: " + randomFileName);
            System.out.println("文件大小: " + file.length() + " 字节");
            
            // Show the content of the created file
            System.out.println("\n文件内容预览:");
            System.out.println(responseBody.length() > 200 ? responseBody.substring(0, 200) + "..." : responseBody);
            
        } catch (Exception e) {
            System.out.println("发生错误: " + e.getMessage());
            e.printStackTrace();
        }
    }
}