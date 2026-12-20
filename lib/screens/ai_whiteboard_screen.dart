
import 'package:material_ui/material_ui.dart';

class AIWhiteboardScreen extends StatefulWidget {
  const AIWhiteboardScreen({super.key});

  @override
  State<AIWhiteboardScreen> createState() =>
      _AIWhiteboardScreenState();
}

class _AIWhiteboardScreenState
    extends State<AIWhiteboardScreen> {
  final List<_Stroke> _strokes = [];
  final List<_Stroke> _redoStack = [];

  _Stroke? _activeStroke;

  Color _selectedColor = Colors.black;
 final double _strokeWidth = 5.0;
  bool _isEraser = false;

  void _startDrawing(DragStartDetails details) {
    setState(() {
      _activeStroke = _Stroke(
        points: [details.localPosition],
        color: _isEraser ? Colors.white : _selectedColor,
        width: _isEraser ? 22 : _strokeWidth,
      );
    });
  }

  void _continueDrawing(DragUpdateDetails details) {
    if (_activeStroke == null) return;

    setState(() {
      _activeStroke!.points.add(details.localPosition);
    });
  }

  void _finishDrawing(DragEndDetails details) {
    if (_activeStroke == null) return;

    setState(() {
      _strokes.add(_activeStroke!);
      _activeStroke = null;
      _redoStack.clear();
    });
  }

  void _undo() {
    if (_strokes.isEmpty) return;

    setState(() {
      _redoStack.add(_strokes.removeLast());
    });
  }

  void _redo() {
    if (_redoStack.isEmpty) return;

    setState(() {
      _strokes.add(_redoStack.removeLast());
    });
  }

  void _clearBoard() {
    setState(() {
      _strokes.clear();
      _redoStack.clear();
      _activeStroke = null;
    });
  }

  void _selectColor(Color color) {
    setState(() {
      _selectedColor = color;
      _isEraser = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F3FF),
      appBar: AppBar(
        title: const Text(
          'AI Whiteboard',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: 'Undo',
            onPressed: _undo,
            icon: const Icon(Icons.undo),
          ),
          IconButton(
            tooltip: 'Redo',
            onPressed: _redo,
            icon: const Icon(Icons.redo),
          ),
          IconButton(
            tooltip: 'Clear board',
            onPressed: _clearBoard,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  tooltip: 'Pen',
                  onPressed: () {
                    setState(() {
                      _isEraser = false;
                    });
                  },
                  icon: const Icon(Icons.edit),
                  color: !_isEraser
                      ? Colors.deepPurple
                      : Colors.grey,
                ),
                IconButton(
                  tooltip: 'Eraser',
                  onPressed: () {
                    setState(() {
                      _isEraser = true;
                    });
                  },
                  icon: const Icon(Icons.auto_fix_normal),
                  color: _isEraser
                      ? Colors.deepPurple
                      : Colors.grey,
                ),
                const VerticalDivider(width: 20),
                _colorButton(Colors.black),
                _colorButton(Colors.red),
                _colorButton(Colors.blue),
                _colorButton(Colors.green),
                const Spacer(),
                IconButton(
                  tooltip: 'AI Assistant',
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'AI Whiteboard assistance will be connected next.',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.auto_awesome),
                  color: Colors.deepPurple,
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.deepPurple.shade100,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onPanStart: _startDrawing,
                  onPanUpdate: _continueDrawing,
                  onPanEnd: _finishDrawing,
                  child: CustomPaint(
                    painter: _WhiteboardPainter(
                      strokes: _strokes,
                      activeStroke: _activeStroke,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              children: [
                const Icon(
                  Icons.touch_app,
                  color: Colors.deepPurple,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Draw, write and organise your ideas.',
                    style: TextStyle(color: Colors.black54),
                  ),
                ),
                Text(
                  _isEraser ? 'Eraser' : 'Pen',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _colorButton(Color color) {
    final bool selected =
        !_isEraser && _selectedColor == color;

    return GestureDetector(
      onTap: () => _selectColor(color),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 5),
        width: 25,
        height: 25,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(
            color: selected
                ? Colors.deepPurple
                : Colors.grey.shade300,
            width: selected ? 3 : 1,
          ),
        ),
      ),
    );
  }
}

class _Stroke {
  final List<Offset> points;
  final Color color;
  final double width;

  _Stroke({
    required this.points,
    required this.color,
    required this.width,
  });
}

class _WhiteboardPainter extends CustomPainter {
  final List<_Stroke> strokes;
  final _Stroke? activeStroke;

  _WhiteboardPainter({
    required this.strokes,
    required this.activeStroke,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final stroke in strokes) {
      _drawStroke(canvas, stroke);
    }

    if (activeStroke != null) {
      _drawStroke(canvas, activeStroke!);
    }
  }

  void _drawStroke(Canvas canvas, _Stroke stroke) {
    final paint = Paint()
      ..color = stroke.color
      ..strokeWidth = stroke.width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    if (stroke.points.length == 1) {
      canvas.drawCircle(
        stroke.points.first,
        stroke.width / 2,
        paint..style = PaintingStyle.fill,
      );
      return;
    }

    final path = Path()
      ..moveTo(
        stroke.points.first.dx,
        stroke.points.first.dy,
      );

    for (final point in stroke.points.skip(1)) {
      path.lineTo(point.dx, point.dy);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _WhiteboardPainter oldDelegate) {
    return true;
  }
}
