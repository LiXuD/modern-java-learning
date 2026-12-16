package lab;

import java.io.DataInputStream;
import java.io.InputStream;

public final class SdkProbe {
    public static void main(String[] args) throws Exception {
        System.out.println("java.version=" + System.getProperty("java.version"));
        System.out.println("java.vendor=" + System.getProperty("java.vendor"));
        System.out.println("java.home=" + System.getProperty("java.home"));
        System.out.println("java.class.version=" + System.getProperty("java.class.version"));
        System.out.println("JAVA_HOME=" + System.getenv("JAVA_HOME"));
        System.out.println("os.arch=" + System.getProperty("os.arch"));
        try (InputStream raw = SdkProbe.class.getResourceAsStream("SdkProbe.class")) {
            if (raw == null) throw new IllegalStateException("Class resource missing");
            try (DataInputStream in = new DataInputStream(raw)) {
                if (in.readInt() != 0xCAFEBABE) throw new IllegalStateException("Invalid class magic");
                int minor = in.readUnsignedShort();
                int major = in.readUnsignedShort();
                System.out.println("class.file.version=" + major + "." + minor);
            }
        }
        System.out.println("probe=PASS");
    }
}
