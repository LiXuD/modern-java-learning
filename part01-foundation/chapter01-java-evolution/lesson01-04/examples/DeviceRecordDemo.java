public class DeviceRecordDemo {
    record Device(String id, String name) {}
    public static void main(String[] args) {
        Device device = new Device("D001", "服务器");
        System.out.println(device.id());
        System.out.println(device.name());
        System.out.println(device.getClass().isRecord());
    }
}
