import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class RandomController9374 {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello, World!";
    }
}