import 'package:flutter/material.dart';

class TargetBox extends StatelessWidget {
  final int index;
  final Color? currentColor;
  final Color targetColor;
  final Function(Color) onAccept;
  final VoidCallback onRemove;

  const TargetBox({
    super.key,
    required this.index,
    required this.currentColor,
    required this.targetColor,
    required this.onAccept,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return DragTarget<Color>(
      onWillAccept: (color) => color == targetColor,
      onAccept: (color) => onAccept(color),
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;
        final isCorrectColor =
            candidateData.isNotEmpty && candidateData.first == targetColor;
        final isWrongColor =
            candidateData.isNotEmpty && candidateData.first != targetColor;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: currentColor ?? targetColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isWrongColor
                  ? Colors.red
                  : (isCorrectColor
                  ? Colors.green
                  : targetColor.withOpacity(0.3)),
              width: isHovering ? 3 : 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),

          child: currentColor != null
              ? Stack(
            children: [
              Center(
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: currentColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              //to remove color
              Positioned(
                top: 4,
                right: 4,
                child: GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      size: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
            ],
          )
              : null,
        );
      },
    );
  }
}
