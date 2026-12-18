package lab;

public final class ToolchainProbe {
    public static void main(String[] args) {
        System.out.println("java.version=" + System.getProperty("java.version"));
        if (!"1.8".equals(System.getProperty("java.specification.version"))) {
            throw new IllegalStateException("This verification must run on Java 8.");
        }
        System.out.println("probe=PASS");
    }
}
