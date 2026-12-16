package minezada.corte;

import java.util.List;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.stream.Stream;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.world.item.ItemStack;
import net.neoforged.neoforge.common.ItemAbility;
import org.spongepowered.asm.mixin.Final;
import org.spongepowered.asm.mixin.Mixin;
import org.spongepowered.asm.mixin.Shadow;
import org.spongepowered.asm.mixin.Unique;
import org.spongepowered.asm.mixin.injection.At;
import org.spongepowered.asm.mixin.injection.Inject;
import org.spongepowered.asm.mixin.injection.callback.CallbackInfoReturnable;

// O original testa todos os itens do jogo a cada receita. Aqui testa uma vez por ferramenta e guarda.
@Mixin(targets = "vectorwing.farmersdelight.common.crafting.ingredient.ItemAbilityIngredient", remap = false)
public class ItemAbilityIngredientMixin {
    @Unique private static final Map<ItemAbility, List<ItemStack>> minezada$itens = new ConcurrentHashMap<>();
    @Shadow @Final protected ItemAbility itemAbility;

    @Inject(method = "getItems", at = @At("HEAD"), cancellable = true, remap = false)
    private void minezada$guardados(CallbackInfoReturnable<Stream<ItemStack>> volta) {
        volta.setReturnValue(minezada$itens.computeIfAbsent(itemAbility, a -> BuiltInRegistries.ITEM.stream()
                .map(ItemStack::new).filter(i -> i.canPerformAction(a)).toList()).stream().map(ItemStack::copy));
    }
}
