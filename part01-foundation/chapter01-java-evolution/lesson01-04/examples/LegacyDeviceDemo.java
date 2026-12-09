import java.util.Objects;
public class LegacyDeviceDemo {
    static final class Device {
        private final String id, name;
        Device(String id, String name) { this.id = id; this.name = name; }
        public String getId() { return id; }
        public String getName() { return name; }
        @Override public boolean equals(Object obj) {
            if (this == obj) return true;
            if (!(obj instanceof Device)) return false;
            Device other = (Device) obj;
            return Objects.equals(id, other.id) && Objects.equals(name, other.name);
        }
        @Override public int hashCode() { return Objects.hash(id, name); }
        @Override public String toString() { return "Device[id=" + id + ", name=" + name + "]"; }
    }
    public static void main(String[] args) {
        Device d = new Device("D001", "服务器");
        System.out.println(d.getId());
        System.out.println(d.getName());
        System.out.println(d.equals(new Device("D001", "服务器")));
    }
}
