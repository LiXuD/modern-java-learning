public class ModernVersion {
    public static void main(String[] args) {
        Runtime.Version running = Runtime.version();
        print("running", running);
        String[] samples = args.length == 0
                ? new String[]{"21.0.13", "25.0.5.1", "28-ea+10"}
                : args;
        for (String sample : samples) {
            try {
                print("sample", Runtime.Version.parse(sample));
            } catch (IllegalArgumentException e) {
                System.out.println("Invalid version: " + sample);
            }
        }
        Runtime.Version a = Runtime.Version.parse("21.0.9");
        Runtime.Version b = Runtime.Version.parse("21.0.13");
        System.out.println("lexical comparison says 21.0.9 > 21.0.13: "
                + ("21.0.9".compareTo("21.0.13") > 0));
        System.out.println("numeric version says 21.0.9 < 21.0.13: "
                + (a.compareTo(b) < 0));
    }

    private static void print(String label, Runtime.Version v) {
        System.out.printf(
                "%s: %s | feature=%d interim=%d update=%d patch=%d pre=%s build=%s optional=%s%n",
                label, v, v.feature(), v.interim(), v.update(), v.patch(),
                v.pre().orElse("(none)"),
                v.build().map(String::valueOf).orElse("(none)"),
                v.optional().orElse("(none)"));
    }
}
