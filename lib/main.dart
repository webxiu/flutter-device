import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // 此小部件是应用程序的根。
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        //这是您的应用程序的主题。
        //
        //试试这个：试着用“flutter-run”运行你的应用程序。你会看到的
        //该应用程序有一个紫色工具栏。然后，在不退出应用程序的情况下，
        //尝试将下面配色方案中的种子颜色更改为Colors.green
        //然后调用“热重新加载”（保存更改或按“热”
        //在Flutter支持的IDE中，点击“reload”按钮，或者在使用时按下“r”
        //启动应用程序的命令行）。
        //
        //请注意，计数器没有重置回零；应用程序
        //在重新加载过程中，状态不会丢失。要重置状态，请使用hot
        //请重新启动。
        //
        //这也适用于代码，而不仅仅是值：大多数代码更改都可以
        //仅通过热重新加载进行测试。
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo 首页'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title}); 
  //此小部件是您的应用程序的主页。它是有状态的，意味着
  //它有一个State对象（定义如下），其中包含影响
  //它看起来怎么样。
  //此类是状态的配置。它保存了这些值（在这个
  //（如果是标题）由家长提供（在这种情况下是应用程序小部件），以及
  //采用State的构建方法。Widget子类中的字段是始终标记为“最终”。

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      //这个对setState的调用告诉Flutter框架
      //此状态已更改，这将导致它重新运行下面的生成方法
      //以便显示器能够反映更新的值。如果我们改变了
      //_counter如果不调用setState（），则构建方法将不会
      //再次呼叫，所以似乎什么都没发生。
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    //每次调用setState时都会重新运行此方法，例如按原样运行
    //通过上面的_incrementCounter方法。
    //
    //Flutter框架已经过优化，可以重新运行构建方法
    //快速，这样你就可以重建任何需要更新的东西
    //而不是必须单独更改小部件的实例。
    return Scaffold(
      appBar: AppBar(
        //尝试一下：尝试将此处的颜色更改为特定颜色（
        //颜色，也许是琥珀色？)并触发热重新加载以查看AppBar
        //改变颜色，而其他颜色保持不变。
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        //在这里，我们从创建的MyHomePage对象中获取值
        //App.build方法，并使用它来设置我们的appbar标题。
        title: Text(widget.title),
      ),
      body: Center(
        //Center是一个布局小部件。它需要一个孩子，并将其定位在父母中间。
        child: Column(
          //Column也是一个布局小部件。这需要一份儿childre列表，
          //将它们垂直排列。默认情况下，它会调整大小以适应其
          //children是水平的，并试图和父母一样高。
          //
          //列具有各种属性来控制其自身大小和
          //它如何定位自己的孩子。在这里，我们使用mainAxisAlign
          //让孩子们垂直居中；这里的主轴是垂直轴，因为列是垂直的（横轴为水平）。
          //
          //试试这个：调用“调试绘制”（选择“切换调试绘制”）
          //在IDE中执行操作，或在控制台中按“p”），以查看每个小部件的线框。
          mainAxisAlignment: .center,
          children: [
            const Text('各位皮友, 这是我的第一个Flutter应用, 点击按钮次数:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
