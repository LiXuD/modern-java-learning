import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;
public class StreamContractDemo {
    public static void main(String[] args) {
        List<String> names = Stream.of("Java", "Spring").toList();
        System.out.println(names);
        try {
            names.add("MyBatis");
            throw new AssertionError("Expected UnsupportedOperationException");
        } catch (UnsupportedOperationException expected) {
            System.out.println(expected.getClass().getSimpleName());
        }
        List<String> mutable = Stream.of("Java", "Spring").collect(Collectors.toCollection(ArrayList::new));
        mutable.add("MyBatis");
        System.out.println(mutable);
    }
}
