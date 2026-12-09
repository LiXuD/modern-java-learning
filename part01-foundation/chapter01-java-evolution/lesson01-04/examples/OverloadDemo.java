public class OverloadDemo {
    static void print(Object value) { System.out.println("Object"); }
    static void print(String value) { System.out.println("String"); }
    public static void main(String[] args) { print(null); }
}
