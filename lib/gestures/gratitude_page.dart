import 'package:flutter/material.dart';

class GratitudePage extends StatefulWidget {
  const GratitudePage({super.key});

  @override
  GratitudePageState createState() => GratitudePageState();
}

class GratitudePageState extends State<GratitudePage> {
  Offset _currentOffset = Offset.zero; // icon offest
  double _currentScale = 1.0; // original size
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: <Widget>[
              ///   Gestures
              GestureDetector(
                onTap: () => print("Tapped"),
                onDoubleTap: () => print("Double Tapped"),
                onLongPress: () => print("Long Pressed"),
                onPanUpdate: (details) {
                  print("onPanUpdate");
                },
                onHorizontalDragEnd: (details) {
                  if (details.primaryVelocity! < 0) {
                    print("Dragged Right to Left");
                  } else {
                    print("Dragged Left to Right");
                  }
                },
                child: Container(
                  color: Colors.lightGreen,
                  height: 150,
                  width: double.infinity,
                  child: Center(child: Text("Try Gestures")),
                ),
              ),

              ///   Draggable
              Draggable<int>(
                data: Colors.deepOrange.value,
                child: Icon(Icons.palette, color: Colors.deepOrange, size: 48),
                childWhenDragging:
                    Icon(Icons.palette, color: Colors.grey, size: 48),
                feedback: Icon(Icons.brush, color: Colors.deepOrange, size: 80),
              ),

              /// DragTarget
              DragTarget<int>(
                onAcceptWithDetails: (colorValue) {
                  print("Accepted color: $colorValue");
                },
                builder: (context, acceptedData, rejectedData) {
                  return Container(
                    height: 100,
                    width: 200,
                    alignment: Alignment.center,
                    color: acceptedData.isEmpty
                        ? Colors.grey[300]
                        : Color(acceptedData[0]!),
                    child: const Text("Drop Here"),
                  );
                },
              ),

              ///     Scale / zoom
              GestureDetector(
                onScaleUpdate: (details) {
                  print("onScaleUpdate");
                  setState(() {
                    _currentScale = details.scale; // Zoom
                    _currentOffset += details.focalPointDelta; // Position
                  });
                },
                onDoubleTap: () {
                  print("onDoubleTap");
                  setState(() => _currentScale = 2.0); // x2 (double)
                },
                onLongPress: () {
                  print("onLongPress");
                  setState(() {
                    _currentScale = 1.0; // (return to original size)
                    _currentOffset = Offset.zero;
                  });
                },
                child: Transform.scale(
                  scale: _currentScale,
                  child: Transform.translate(
                    offset: _currentOffset,
                    child: Container(
                        color: Colors.lightBlueAccent,
                        child: const Icon(Icons.person, size: 200)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
