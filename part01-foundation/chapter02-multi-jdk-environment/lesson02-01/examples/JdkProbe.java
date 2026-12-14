public class JdkProbe {
    public static void main(String[] args) {
        String[] keys = {"java.version", "java.runtime.version", "java.vendor", "java.specification.version", "java.class.version", "java.vm.name", "os.name", "os.arch", "java.home"};
        for (String key : keys) {
            System.out.println(key + "=" + System.getProperty(key, "(not provided)"));
        }
        System.out.println("probe=PASS");
    }
}
