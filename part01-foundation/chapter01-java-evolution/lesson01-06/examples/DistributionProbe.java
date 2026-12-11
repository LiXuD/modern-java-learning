import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.stream.Collectors;

public class DistributionProbe {
    public static void main(String[] args) throws Exception {
        String[] keys = {"java.version", "java.runtime.version", "java.vendor", "java.vendor.version", "java.vm.name", "java.vm.vendor", "java.specification.version", "java.class.version", "os.name", "os.arch"};
        for (String key : keys) {
            System.out.println(key + "=" + System.getProperty(key, "(not provided)"));
        }
        String result = Arrays.asList("A", "B").stream().collect(Collectors.joining(","));
        byte[] hash = MessageDigest.getInstance("SHA-256").digest("abc".getBytes(StandardCharsets.UTF_8));
        StringBuilder hex = new StringBuilder();
        for (byte b : hash) hex.append(String.format("%02x", b & 0xff));
        if (!"A,B".equals(result) || !"ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad".equals(hex.toString())) {
            throw new AssertionError("smoke test failed");
        }
        System.out.println("join=" + result);
        System.out.println("sha256=" + hex);
        System.out.println("smoke=PASS");
    }
}
