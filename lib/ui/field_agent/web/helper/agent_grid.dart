import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/field_agent/field_agent_controller.dart';
import 'package:field_go_api/ui/field_agent/web/helper/card_tile.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:shimmer/shimmer.dart';

class AgentGrid extends ConsumerStatefulWidget {
  const AgentGrid({super.key});

  @override
  ConsumerState<AgentGrid> createState() => _AgentGridState();
}

class _AgentGridState extends ConsumerState<AgentGrid> {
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
    return Expanded(
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 16 / 11,
        ),
        itemCount: ref.read(fieldAgentProviderController).agent.length,
        itemBuilder: (context, index) {
          return (enabled)
              ? Shimmer.fromColors(
                  enabled: enabled,
                  baseColor: AppColor.clrGreyB5B5B5.withValues(alpha: 0.6),
                  highlightColor: AppColor.clrEEF1FF,
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.grey.shade200),
                  ),
                )
              : CardTile(index: index);
        },
      ),
    );
  }
}