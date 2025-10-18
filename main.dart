import 'package:flutter/material.dart';
import 'package:newapp/HomeWork1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.teal,
        textTheme: TextTheme(titleMedium: TextStyle(color: Colors.teal)),
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: HomeScreen(),
    );
  }
}


class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Colors.red[300],
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text("Single Child"),
        actions: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.no_accounts),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.notification_add),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Badge(
                  isLabelVisible: true,
                  backgroundColor: Colors.red,
                  label: Text("8"),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.no_accounts),
          ),
        ],
      ),
      drawer: Drawer(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              UserAccountsDrawerHeader(
                accountName: Text("Mustafa"),
                accountEmail: Text("Mu@gmail.com"),
                currentAccountPicture: Container(
                  child: Icon(Icons.person),
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Container(child: Text("Settings ")),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Hmed "),
                  subtitle: Text("progrrammer"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Hmed "),
                  subtitle: Text("progrrammer"),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Hmed "),
                  subtitle: Text("progrrammer"),
                ),
              ),
            ],
          ),
        ),
      ),
      //  body: SingleChildScrollView(
      //   scrollDirection: Axis.vertical,
      //   child: Column(
      //     children: [
      //         Container(color: Colors.red,),
      //          Container(color: Colors.black,),
      //           Container(color: Colors.blue,),
      //     ],
      //   ),
      //  ),
      body: ListView.builder(
        itemCount: 60,
        scrollDirection: Axis.vertical,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              onLongPress: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StackWidget()),
                );
              },
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MyHomePage(title: "First"),
                  ),
                );
              },
              autofocus: true,
              textColor: Colors.blue,
              style: ListTileStyle.list,
              focusColor: Colors.blue,
              isThreeLine: true,
              leading: Icon(Icons.person),
              title: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 10,
                    child: Container(
                      width: 200,
                      child: Text("ZAK Ahmed Ali Saleh"),
                    ),
                  ),
                  Expanded(flex: 2, child: Text("${index}")),
                ],
              ),
              subtitle: Text(" Helo Number ${index}"),
            ),
          );
        },
      ),
    );
  }
}

class StackWidget extends StatefulWidget {
  const StackWidget({super.key});

  @override
  State<StackWidget> createState() => _StackWidgetState();
}

class _StackWidgetState extends State<StackWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            left: 20,
            child: Container(height: 200, width: 300, color: Colors.red),
          ),
          Positioned(
            top: 150,
            child: Container(height: 300, color: Colors.blue),
          ),
          Container(height: 100, color: Colors.amber),
        ],
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Colors.red[300],
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
        actions: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.no_accounts),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(Icons.notification_add),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Badge(
                  isLabelVisible: true,
                  backgroundColor: Colors.red,
                  label: Text("8"),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.no_accounts),
          ),
        ],
      ),
      drawer: Drawer(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView(
            children: [
              UserAccountsDrawerHeader(
                accountName: Text("Mustafa"),
                accountEmail: Text("Mu@gmail.com"),
                currentAccountPicture: Container(
                  child: Icon(Icons.person),
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.green[50],
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Container(child: Text("Settings ")),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Hmed "),
                  subtitle: Text("progrrammer"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Hmed "),
                  subtitle: Text("progrrammer"),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Hmed "),
                  subtitle: Text("progrrammer"),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  height: 100,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    border:
                        Border.all(), // Fixed: Added Border.all() for visible border
                    borderRadius: BorderRadius.circular(
                      8,
                    ), // Added for better appearance
                  ),
                  child: const Center(child: Text("Hello World")),
                ),
              ),
              const Text('You have pushed the button this many times:'),
              const SizedBox(height: 20), // Added spacing
              SizedBox(
                // Fixed: Wrapped ListView with SizedBox to constrain height
                height: 60, // Set a fixed height for horizontal ListView
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  addAutomaticKeepAlives: true,
                  itemExtent: 50,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text("HW"),
                      ), // Shorter text for circles
                    ),
                    const SizedBox(width: 10), // Added spacing between circles
                    Container(
                      width: 50, // Added missing width
                      height: 50, // Added missing height
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SizedBox(
                  width: 200,
                  // Fixed: Wrapped ListView with SizedBox to constrain height
                  height: 200, // Set a fixed height for horizontal ListView
                  child: ListView(
                    scrollDirection: Axis.vertical,
                    addAutomaticKeepAlives: true,
                    itemExtent: 50,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text("HW"),
                        ), // Shorter text for circles
                      ),
                      const SizedBox(
                        width: 10,
                      ), // Added spacing between circles
                      Container(
                        width: 50, // Added missing width
                        height: 50, // Added missing height
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(child: Text("HW")),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(child: Text("HW")),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(child: Text("HW")),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(child: Text("HW")),
                      ),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(child: Text("HW")),
                      ),
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(child: Text("HW")),
                      ),
                    ],
                  ),
                ),
              ),
              Flexible(
                child: Container(
                  color: Colors.amberAccent,
                  child: Text("data"),
                ),
              ),
              SizedBox(
                // Fixed: Wrapped ListView with SizedBox to constrain height
                height: 60, // Set a fixed height for horizontal ListView
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  addAutomaticKeepAlives: true,
                  itemExtent: 50,
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text("HW"),
                      ), // Shorter text for circles
                    ),
                    const SizedBox(width: 10), // Added spacing between circles
                    Container(
                      width: 50, // Added missing width
                      height: 50, // Added missing height
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(child: Text("HW")),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20), // Added spacing
              Text(
                '$_counter',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
