import jdk.incubator.vector.IntVector;
import jdk.incubator.vector.VectorSpecies;
public class VectorDemo {
    public static void main(String[] args) {
        VectorSpecies<Integer> species = IntVector.SPECIES_128;
        int[] a = {1, 2, 3, 4};
        int[] b = {10, 20, 30, 40};
        int[] result = new int[4];
        IntVector.fromArray(species, a, 0).add(IntVector.fromArray(species, b, 0)).intoArray(result, 0);
        System.out.println(java.util.Arrays.toString(result));
    }
}
