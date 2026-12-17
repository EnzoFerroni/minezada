package minezada.corte;

import java.util.stream.BaseStream;
import java.util.stream.Stream;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;

// O original le os emotes do jogador em paralelo. Com um arquivo defeituoso, ele segue antes de as outras threads
// terminarem de gravar na lista, e o jogo fecha ao abrir. Aqui le um por vez.
@Mixin(targets = "io.github.kosmx.emotes.server.serializer.EmoteSerializer", remap = false)
public class EmoteSerializerMixin {
    @Redirect(method = "serializeEmotes", at = @At(value = "INVOKE", target = "Ljava/util/stream/Stream;parallel()Ljava/util/stream/BaseStream;"), remap = false)
    private static BaseStream<?, ?> minezada$umPorVez(Stream<?> arquivos) {
        return arquivos;
    }
}
