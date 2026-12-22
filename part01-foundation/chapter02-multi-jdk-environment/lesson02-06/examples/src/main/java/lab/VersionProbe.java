package lab;

import java.io.DataInputStream;
import java.io.IOException;
import java.io.InputStream;

public final class VersionProbe {
    private VersionProbe() {
    }

    public static void main(String[] args) throws IOException {
        System.out.println("entered main");
        System.out.println("java.version=" + System.getProperty("java.version"));
        System.out.println("java.class.version=" + System.getProperty("java.class.version"));

        InputStream resource = VersionProbe.class.getResourceAsStream("VersionProbe.class");
        if (resource == null) {
            throw new IOException("VersionProbe.class resource missing");
        }
        try (DataInputStream in = new DataInputStream(resource)) {
            if (in.readInt() != 0xCAFEBABE) {
                throw new IOException("Invalid class file magic");
            }
            int minor = in.readUnsignedShort();
            int major = in.readUnsignedShort();
            System.out.println("resource.version=" + major + "." + minor);
        }
    }
}
