package gala;

import com.mojang.serialization.MapCodec;
import net.minecraft.block.Block;
import net.minecraft.block.BlockState;
import net.minecraft.block.HorizontalFacingBlock;
import net.minecraft.block.ShapeContext;
import net.minecraft.entity.EntityType;
import net.minecraft.entity.decoration.DisplayEntity;
import net.minecraft.entity.player.PlayerEntity;
import net.minecraft.item.ItemPlacementContext;
import net.minecraft.state.StateManager;
import net.minecraft.util.ActionResult;
import net.minecraft.util.hit.BlockHitResult;
import net.minecraft.util.math.BlockPos;
import net.minecraft.util.math.Box;
import net.minecraft.util.shape.VoxelShape;
import net.minecraft.world.BlockView;
import net.minecraft.world.World;

public class Silla extends HorizontalFacingBlock {
    public static final MapCodec<Silla> CODEC = createCodec(Silla::new);

    public Silla(Settings settings) { super(settings); }

    @Override
    protected MapCodec<? extends HorizontalFacingBlock> getCodec() { return CODEC; }

    @Override
    protected void appendProperties(StateManager.Builder<Block, BlockState> builder) { builder.add(FACING); }

    @Override
    public BlockState getPlacementState(ItemPlacementContext ctx) {
        return getDefaultState().with(FACING, ctx.getHorizontalPlayerFacing().getOpposite());
    }

    @Override
    protected VoxelShape getOutlineShape(BlockState state, BlockView world, BlockPos pos, ShapeContext context) {
        return Block.createCuboidShape(1, 0, 1, 15, 9, 15);
    }

    @Override
    protected ActionResult onUse(BlockState state, World world, BlockPos pos, PlayerEntity player, BlockHitResult hit) {
        if (!world.isClient && !player.hasVehicle()
                && world.getEntitiesByType(EntityType.ITEM_DISPLAY, new Box(pos), e -> e.getCommandTags().contains("gala_seat")).isEmpty()) {
            DisplayEntity.ItemDisplayEntity seat = new DisplayEntity.ItemDisplayEntity(EntityType.ITEM_DISPLAY, world);
            seat.setPosition(pos.getX() + 0.5, pos.getY() + 0.55, pos.getZ() + 0.5);
            seat.addCommandTag("gala_seat");
            world.spawnEntity(seat);
            player.setYaw(state.get(FACING).asRotation());
            player.startRiding(seat, true);
        }
        return ActionResult.success(world.isClient);
    }
}
