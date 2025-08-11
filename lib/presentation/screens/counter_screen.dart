import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int clickCounter = 0;

  int incrementCounter() {
    setState(() {});
    return clickCounter++;
  }

  void decrementCounter() {
    if (clickCounter > 0) {
      setState(() {
        clickCounter--;
      });
    }
  }

  void refrshCounter(){
    setState(() {
      clickCounter=0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter Screen'),
        
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                clickCounter = 0;
              });
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$clickCounter',
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.w100),
            ),
            Text(
              clickCounter == 0 || clickCounter > 1 ? 'Clicks' : 'Click',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomActionBotton(icon: Icons.refresh,onPress: refrshCounter,),

          SizedBox(height: 10),
          CustomActionBotton(icon: Icons.plus_one,onPress: incrementCounter,),
          SizedBox(height: 10),
          CustomActionBotton(icon: Icons.exposure_minus_1,onPress: decrementCounter,),
        ],
      ),
    );
  }
}

class CustomActionBotton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPress;
  

  const CustomActionBotton({super.key, required this.icon, this.onPress});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(onPressed: onPress,
    shape: StadiumBorder(),
    enableFeedback: true,
    splashColor: Colors.orange,
  
    child: Icon(icon)
    
    );
    
  }
}
