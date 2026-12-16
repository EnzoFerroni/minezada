package minezada.corte;

import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.Constant;
import org.spongepowered.asm.mixin.injection.ModifyConstant;

// O original espera 1 microssegundo entre uma olhada e outra na config e gasta um terco de um nucleo. Aqui espera 1 segundo.
@Mixin(targets = "com.matyrobbrt.mobcapturingtool.util.FileWatcher$WatcherThread", remap = false)
public class FileWatcherMixin {
    @ModifyConstant(method = "run", constant = @Constant(longValue = 1000L), remap = false)
    private long minezada$espera(long nanos) {
        return 1_000_000_000L;
    }
}
