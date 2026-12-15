import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:trendly/core/widgets/custom_search_field.dart';

class ActionCustom extends StatefulWidget {
  const ActionCustom({super.key});

  @override
  State<ActionCustom> createState() => _ActionCustomState();
}

class _ActionCustomState extends State<ActionCustom> {
  bool show = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: .center,
      children: [
        show
            ? SizedBox(
                width: 150.w,
                child: CustomSearchField(
                  onSubmitted: (value) {
                    GoRouter.of(context).push('/search', extra: value.tr());
                  },
                ),
              )
            : SizedBox.shrink(),
        IconButton(
          onPressed: () {
            setState(() {
              show = !show;
            });
          },
          icon: Icon(Icons.search),
        ),
      ],
    );
  }
}
