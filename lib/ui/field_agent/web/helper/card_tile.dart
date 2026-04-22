import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:field_go_api/framework/controller/field_agent/field_agent_controller.dart';
import 'package:field_go_api/ui/utils/app_constants.dart';
import 'package:field_go_api/ui/utils/theme/app_color.dart';
import 'package:field_go_api/ui/utils/widgets/common_text.dart';

class CardTile extends ConsumerWidget {
  final int index;

  const CardTile({super.key, required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final agentController = ref.watch(fieldAgentProviderController);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: Colors.grey.shade200),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5,
        children: [
          Row(
            children: [
              CircleAvatar(child: Image.asset(AppConstants.strProfileIcon)),
              Spacer(),
              Visibility(
                  visible: agentController.switchValues[index],
                  child: Icon(Icons.edit)
              ),
              SizedBox(width: 5),
              Transform.scale(
                scale: 0.8,
                child: CupertinoSwitch(
                  activeTrackColor: AppColor.clrE4EAFE,
                  inactiveThumbColor: Colors.grey,
                  inactiveTrackColor: AppColor.clrD6D6D6,
                  thumbColor: AppColor.clr8097F0,
                  value: agentController.switchValues[index],
                  onChanged: (val) {
                    agentController.toggleValues(val, index);
                    if (val) {
                      agentController.increaseActiveCount();
                      agentController.decreaseDeactiveCount();
                    } else {
                      agentController.decreaseActiveCount();
                      agentController.increaseDeactiveCount();
                    }
                  },
                ),
              ),
            ],
          ),
          CommonText(text: agentController.agent[index].name ?? "", fontWeight: FontWeight.w600),
          Row(
            spacing: 5,
            children: [
              Icon(Icons.call, color: AppColor.clr8097F0),
              CommonText(text: agentController.agent[index].number ?? "", fontSize: 14, fontWeight: FontWeight.w400),
            ],
          ),
          Row(
            spacing: 5,
            children: [
              Icon(Icons.email, color: AppColor.clr8097F0),
              CommonText(text: agentController.agent[index].email ?? "", fontSize: 14, fontWeight: FontWeight.w400),
            ],
          ),
          CommonText(
            text: "Employee Type: ${agentController.agent[index].employeeType}",
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          CommonText(
            text: "Specialty: ${agentController.agent[index].speciality}",
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        ],
      ),
    );
  }
}