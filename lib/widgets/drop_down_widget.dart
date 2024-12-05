import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oremetrics/const/constant.dart';

import '../Provider/lock_provider.dart';

class DropDownWidget extends ConsumerStatefulWidget {
  const DropDownWidget({
    super.key,
    this.itemAsString,
    this.hint,
    this.options,
    this.onChanged,
    this.filterfn,
    this.showSearchBox = false,
    this.isfixed,
    this.selectedItem,
    this.enabled = true,
    this.dropdownBuilder,
  });

  final String Function(dynamic)? itemAsString;
  final String? selectedItem;
  final String? hint;
  final List<dynamic>? options;
  final void Function(dynamic)? onChanged;
  final bool Function(dynamic, String)? filterfn;
  final bool showSearchBox;
  final bool? isfixed;
  final bool enabled;
  final Widget Function(BuildContext, dynamic)? dropdownBuilder;

  @override
  ConsumerState<DropDownWidget> createState() => _DropDownWidgetState();
}

class _DropDownWidgetState extends ConsumerState<DropDownWidget> {
  @override
  Widget build(BuildContext context) {
    return DropdownSearch(
        enabled: widget.enabled,
        filterFn: widget.filterfn,
        selectedItem: widget.selectedItem,
        dropdownBuilder: widget.dropdownBuilder,
        clearButtonProps: ClearButtonProps(
          icon: widget.isfixed != null
              ? widget.isfixed!
                  ? Icon(
                      Icons.lock_outline_rounded,
                      color: primaryColor,
                    )
                  : const Icon(Icons.lock_open_outlined)
              : const Icon(Icons.lock),
          isVisible: widget.isfixed != null,
          onPressed: () {
            if (widget.hint == 'Pit ID') {
              ref.read(lockProvider.notifier).fixPitID(!widget.isfixed!);
            }
            if (widget.hint == 'Pit Bench Location') {
              ref
                  .read(lockProvider.notifier)
                  .fixPitBenchLocation(!widget.isfixed!);
            }
            if (widget.hint == 'Loading Unit ID') {
              ref
                  .read(lockProvider.notifier)
                  .fixLoadingUnitID(!widget.isfixed!);
            }
            if (widget.hint == 'Loading Operator') {
              ref
                  .read(lockProvider.notifier)
                  .fixLoadingOperator(!widget.isfixed!);
            }

            if (widget.hint == 'Material') {
              ref.read(lockProvider.notifier).fixMinerals(!widget.isfixed!);
            }

            if (widget.hint == 'Stockpile') {
              ref.read(lockProvider.notifier).fixStockpile(!widget.isfixed!);
            }

            if (widget.hint == 'Plant ID') {
              ref.read(lockProvider.notifier).fixPlantID(!widget.isfixed!);
            }

            if (widget.hint == 'Moisture Content') {
              ref
                  .read(lockProvider.notifier)
                  .fixMoistureContent(!widget.isfixed!);
            }

            if (widget.hint == 'Loading Operator') {
              ref
                  .read(lockProvider.notifier)
                  .fixLoadingOperator(!widget.isfixed!);
            }

            if (widget.hint == 'Loading Operator') {
              ref
                  .read(lockProvider.notifier)
                  .fixLoadingOperator(!widget.isfixed!);
            }

            if (widget.hint == 'Loading Unit ID') {
              ref
                  .read(lockProvider.notifier)
                  .fixLoadingUnitID(!widget.isfixed!);
            }

            if (widget.hint == 'Material') {
              ref.read(lockProvider.notifier).fixMinerals(!widget.isfixed!);
            }

            if (widget.hint == 'Section') {
              ref.read(lockProvider.notifier).fixSection(!widget.isfixed!);
            }
          },
        ),
        popupProps: PopupProps.menu(
          showSearchBox:
              (widget.options?.length ?? 0) > 5 ? true : widget.showSearchBox,
          searchDelay: Duration.zero,
          constraints: BoxConstraints.tightForFinite(
              height: (widget.options?.length ?? 0) == 0
                  ? 130
                  : (widget.options?.length ?? 0) < 2
                      ? (widget.options?.length ?? 0) * 180
                      : 200),
          searchFieldProps: TextFieldProps(
            maxLines: 1,
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              contentPadding: const EdgeInsets.all(15),
            ),
          ),
        ),
        dropdownDecoratorProps: DropDownDecoratorProps(
          dropdownSearchDecoration: InputDecoration(
            labelText: widget.hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            contentPadding: const EdgeInsets.all(15),
          ),
        ),
        items: widget.options ?? [],
        itemAsString: widget.itemAsString ?? (item) => item.toString(),
        onChanged: widget.onChanged);
  }
}
