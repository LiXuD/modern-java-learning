import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;
public class LegacyStreamDemo {
    public static void main(String[] args) {
        List<String> names = Stream.of("Java", "Spring").collect(Collectors.toCollection(ArrayList::new));
        names.add("MyBatis");
        System.out.println(names);
    }
}
