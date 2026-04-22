import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/mall/mall_controller.dart';
import 'package:field_go_api/ui/malls/web/helper/mall_tile.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:shimmer/shimmer.dart';

class GridStyle extends ConsumerStatefulWidget {
  const GridStyle({super.key});

  @override
  ConsumerState<GridStyle> createState() => _GridStyleState();
}

class _GridStyleState extends ConsumerState<GridStyle> {
  bool enabled = true;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 1500), () {
      setState(() {
        enabled = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return ref.watch(mallProviderController).mall.isEmpty
        ? CircularProgressIndicator()
        : Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 16 / 4.5,
              ),
              itemCount: ref.read(mallProviderController).mall.length,
              itemBuilder: (context, index) {
                return (enabled)
                    ? Shimmer.fromColors(
                        enabled: enabled,
                        baseColor: AppColor.clrGreyB5B5B5.withValues(alpha: 0.6),
                        highlightColor: AppColor.clrEEF1FF,
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Color(0xffF8F8F8)),
                        ),
                      )
                    : MallTile(index: index);
              },
            ),
          );
  }
}
