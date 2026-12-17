package minezada.corte;

import net.minecraft.client.Minecraft;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Redirect;
import me.guivnf.mods.hats.client.event.ClientEventHandler;

// O original registra eventos em uma thread de carregamento enquanto o jogo percorre a mesma lista, e as vezes o jogo
// fecha ao abrir (#224). Aqui registra na thread principal.
@Mixin(targets = "me.guivnf.mods.hats.HatsMod", remap = false)
public class HatsModMixin {
    @Redirect(method = "clientInit", at = @At(value = "INVOKE", target = "Lme/guivnf/mods/hats/client/event/ClientEventHandler;register()V"), remap = false)
    private static void minezada$naPrincipal() {
        Minecraft.getInstance().execute(ClientEventHandler::register);
    }
}
