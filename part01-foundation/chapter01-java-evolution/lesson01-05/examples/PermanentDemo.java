public class PermanentDemo {
    record Device(String id) {}
    public static void main(String[] args) {
        System.out.println(new Device("D001").id());
    }
}
