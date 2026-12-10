public class LegacyRangeCheck {
    public static void main(String[] args) {
        int value = 100;
        if (value >= Byte.MIN_VALUE && value <= Byte.MAX_VALUE) {
            byte result = (byte) value;
            System.out.println(result);
        }
    }
}
