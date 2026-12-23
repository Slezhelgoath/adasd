package gala;

import net.fabricmc.api.ModInitializer;
import net.minecraft.entity.player.PlayerEntity;
import net.minecraft.item.Item;
import net.minecraft.item.ItemStack;
import net.minecraft.registry.Registries;
import net.minecraft.registry.Registry;
import net.minecraft.server.network.ServerPlayerEntity;
import net.minecraft.util.Hand;
import net.minecraft.util.Identifier;
import net.minecraft.util.TypedActionResult;
import net.minecraft.world.World;

public class Gala implements ModInitializer {
    static class Control extends Item {
        Control() { super(new Item.Settings().maxCount(1)); }

        @Override
        public TypedActionResult<ItemStack> use(World world, PlayerEntity user, Hand hand) {
            if (user instanceof ServerPlayerEntity p && p.getServer().isHost(p.getGameProfile())) {
                p.getServer().getCommandManager().executeWithPrefix(
                        p.getCommandSource().withLevel(2), "function gala:menu");
            }
            return TypedActionResult.success(user.getStackInHand(hand));
        }
    }

    @Override
    public void onInitialize() {
        Registry.register(Registries.ITEM, Identifier.of("gala", "control"), new Control());
    }
}
