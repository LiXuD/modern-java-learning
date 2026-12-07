public class LegacyVersion {
    public static void main(String[] args) {
        String spec = System.getProperty("java.specification.version");
        String feature = spec.startsWith("1.") ? spec.substring(2) : spec;
        System.out.println("specification = " + spec);
        System.out.println("feature       = " + Integer.parseInt(feature));
        System.out.println("java.version  = " + System.getProperty("java.version"));
        System.out.println("runtime       = " + System.getProperty("java.runtime.version"));
        System.out.println("vendor        = " + System.getProperty("java.vendor"));
        System.out.println("version.date  = " + System.getProperty("java.version.date", "(not reported)"));
    }
}
