package gala;

import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.minecraft.block.AbstractBlock;
import net.minecraft.block.Block;
import net.minecraft.block.CarpetBlock;
import net.minecraft.entity.EntityType;
import net.minecraft.item.BlockItem;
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
        reg("silla", new Silla(AbstractBlock.Settings.create().strength(2f).nonOpaque()));
        reg("cortina", new Block(AbstractBlock.Settings.create().strength(2f)));
        reg("pared", new Block(AbstractBlock.Settings.create().strength(2f)));
        reg("escenario", new Block(AbstractBlock.Settings.create().strength(2f)));
        reg("foco", new Block(AbstractBlock.Settings.create().strength(2f).luminance(state -> 15)));
        reg("alfombra", new CarpetBlock(AbstractBlock.Settings.create().strength(0.1f).nonOpaque()));

        ServerTickEvents.END_WORLD_TICK.register(world -> world
                .getEntitiesByType(EntityType.ITEM_DISPLAY, e -> e.getCommandTags().contains("gala_seat") && !e.hasPassengers())
                .forEach(e -> e.discard()));
    }

    private static void reg(String name, Block block) {
        Registry.register(Registries.BLOCK, Identifier.of("gala", name), block);
        Registry.register(Registries.ITEM, Identifier.of("gala", name), new BlockItem(block, new Item.Settings()));
    }
}
