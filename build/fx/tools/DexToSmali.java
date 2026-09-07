// Disassemble a dex into smali using the baksmali shaded inside apktool.jar.
// apktool's copy of baksmali.Main has no main(), so drive the library directly.
// Run (Java 11+ single-file mode):  java -cp apktool.jar build/fx/tools/DexToSmali.java <dex> <outDir>

import com.android.tools.smali.baksmali.Baksmali;
import com.android.tools.smali.baksmali.BaksmaliOptions;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;

public class DexToSmali {
    public static void main(String[] args) throws Exception {
        int api = 21;
        Path dex = Path.of(args[0]);
        File out = new File(args[1]);
        BaksmaliOptions options = new BaksmaliOptions();
        options.apiLevel = api;
        try (InputStream in = new BufferedInputStream(Files.newInputStream(dex))) {
            DexBackedDexFile file = DexBackedDexFile.fromInputStream(Opcodes.forApi(api), in);
            if (!Baksmali.disassembleDexFile(file, out, 1, options)) {
                System.exit(1);
            }
        }
    }
}
