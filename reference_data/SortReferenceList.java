import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.zip.Deflater;
import java.util.zip.GZIPInputStream;
import java.util.zip.GZIPOutputStream;

/**
 * Rewrites reference lists (*.ser.z, a gzipped, serialized HashMap<String, String> of UUID -> description) so that they
 * compress better: the entries are written as a LinkedHashMap ordered by their description, so similar flow names end
 * up next to each other, and compressed at the highest level. For the EF 3.1 elementary flows this saves about 37 %.
 *
 * ilcd-validation reads the list as a HashMap, which a LinkedHashMap is, so the rewritten lists work with every version.
 * The content is unchanged; each file is read back and compared with the original before it is replaced.
 *
 * Usage (Java 11 or later): java reference_data/SortReferenceList.java <list.ser.z>...
 */
public class SortReferenceList {

	public static void main(String[] args) throws Exception {
		if (args.length == 0) {
			System.err.println("usage: java SortReferenceList.java <list.ser.z>...");
			System.exit(1);
		}
		for (String arg : args) {
			sort(new File(arg));
		}
	}

	private static void sort(File file) throws Exception {
		HashMap<String, String> map = read(file);

		List<Map.Entry<String, String>> entries = new ArrayList<>(map.entrySet());
		entries.sort(Comparator.comparing((Map.Entry<String, String> e) -> e.getValue()).thenComparing(Map.Entry::getKey));
		LinkedHashMap<String, String> sorted = new LinkedHashMap<>();
		for (Map.Entry<String, String> e : entries) {
			sorted.put(e.getKey(), e.getValue());
		}

		File tmp = new File(file.getPath() + ".tmp");
		write(sorted, tmp);
		if (!read(tmp).equals(map)) {
			tmp.delete();
			throw new IllegalStateException("rewritten list differs from the original: " + file);
		}

		long before = file.length();
		if (!tmp.renameTo(file)) {
			throw new IOException("cannot replace " + file);
		}
		System.out.printf("%s: %d entries, %d -> %d bytes%n", file, map.size(), before, file.length());
	}

	@SuppressWarnings("unchecked")
	private static HashMap<String, String> read(File file) throws Exception {
		try (ObjectInputStream in = new ObjectInputStream(new GZIPInputStream(new FileInputStream(file)))) {
			return (HashMap<String, String>) in.readObject();
		}
	}

	private static void write(LinkedHashMap<String, String> map, File file) throws IOException {
		try (ObjectOutputStream out = new ObjectOutputStream(new GZIPOutputStream(new FileOutputStream(file)) {
			{
				def.setLevel(Deflater.BEST_COMPRESSION);
			}
		})) {
			out.writeObject(map);
		}
	}
}
