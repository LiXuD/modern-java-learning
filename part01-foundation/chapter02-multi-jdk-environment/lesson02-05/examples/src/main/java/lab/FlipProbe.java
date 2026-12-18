package lab;

import java.nio.ByteBuffer;

public final class FlipProbe {
    public static void main(String[] args) {
        ByteBuffer buffer = ByteBuffer.allocate(1);
        buffer.put((byte) 42);
        buffer.flip();
        System.out.println("value=" + buffer.get());
    }
}
