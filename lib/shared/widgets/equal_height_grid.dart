import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Lays children out in [columns] equal-width columns and gives every child
/// the height of the tallest one, so all cells match in size across rows.
class EqualHeightGrid extends MultiChildRenderObjectWidget {
  final int columns;
  final double spacing;
  final double runSpacing;

  const EqualHeightGrid({
    super.key,
    required this.columns,
    this.spacing = 20,
    this.runSpacing = 20,
    super.children,
  }) : assert(columns > 0);

  @override
  RenderEqualHeightGrid createRenderObject(BuildContext context) =>
      RenderEqualHeightGrid(
        columns: columns,
        spacing: spacing,
        runSpacing: runSpacing,
      );

  @override
  void updateRenderObject(
    BuildContext context,
    RenderEqualHeightGrid renderObject,
  ) {
    renderObject
      ..columns = columns
      ..spacing = spacing
      ..runSpacing = runSpacing;
  }
}

class _GridParentData extends ContainerBoxParentData<RenderBox> {}

class RenderEqualHeightGrid extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _GridParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _GridParentData> {
  RenderEqualHeightGrid({
    required this._columns,
    required this._spacing,
    required this._runSpacing,
  });

  int _columns;
  int get columns => _columns;
  set columns(int value) {
    if (value == _columns) return;
    _columns = value;
    markNeedsLayout();
  }

  double _spacing;
  double get spacing => _spacing;
  set spacing(double value) {
    if (value == _spacing) return;
    _spacing = value;
    markNeedsLayout();
  }

  double _runSpacing;
  double get runSpacing => _runSpacing;
  set runSpacing(double value) {
    if (value == _runSpacing) return;
    _runSpacing = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _GridParentData) {
      child.parentData = _GridParentData();
    }
  }

  @override
  void performLayout() {
    final width = constraints.maxWidth;
    final cellWidth = math.max(
      0.0,
      (width - (columns - 1) * spacing) / columns,
    );

    // Pass 1: measure each child at the cell width to find the tallest.
    var tallest = 0.0;
    var child = firstChild;
    while (child != null) {
      child.layout(
        BoxConstraints.tightFor(width: cellWidth),
        parentUsesSize: true,
      );
      tallest = math.max(tallest, child.size.height);
      child = childAfter(child);
    }

    // Pass 2: give every child the same size and place it in the grid.
    var index = 0;
    child = firstChild;
    while (child != null) {
      child.layout(BoxConstraints.tight(Size(cellWidth, tallest)));
      final row = index ~/ columns;
      final col = index % columns;
      (child.parentData! as _GridParentData).offset = Offset(
        col * (cellWidth + spacing),
        row * (tallest + runSpacing),
      );
      index++;
      child = childAfter(child);
    }

    final rows = index == 0 ? 0 : (index + columns - 1) ~/ columns;
    size = constraints.constrain(
      Size(width, rows == 0 ? 0 : rows * tallest + (rows - 1) * runSpacing),
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
