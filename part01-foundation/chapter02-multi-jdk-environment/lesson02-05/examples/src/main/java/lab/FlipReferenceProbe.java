package lab;

import java.nio.Buffer;
import java.nio.ByteBuffer;

public final class FlipReferenceProbe {
    public static void main(String[] args) {
        ByteBuffer buffer = ByteBuffer.allocate(1);
        Buffer parent = buffer;
        System.out.println("sameObject=" + (parent == buffer));

        buffer.put((byte) 42);
        parent.flip();
        System.out.println("parent=" + buffer.get());

        // Reading one byte advanced the position to 1 again.
        buffer.flip();
        System.out.println("buffer=" + buffer.get());
    }
}
