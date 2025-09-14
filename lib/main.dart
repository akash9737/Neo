import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:neo/Account.dart';
import 'package:neo/Collections.dart';
import 'package:neo/Etf.dart';
import 'package:neo/FundPage.dart';
import 'package:neo/IpoPage.dart';
import 'package:neo/Nifty50.dart';
import 'package:neo/SearchPage.dart';
import 'package:neo/SettingsPage.dart';
import 'package:lottie/lottie.dart';
import 'package:neo/splacescreen.dart';
//import 'package:firebase_core/firebase_core.dart';
//import 'firebase_options.dart';



void main() async {


  runApp( NeoApp());
}






class NeoApp extends StatefulWidget {
  @override
  _NeoAppState createState() => _NeoAppState();
}

class _NeoAppState extends State<NeoApp> {
  bool _isDarkMode = false;


  // Load dark mode preference from storage


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Stock",
      debugShowCheckedModeBanner: false,
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: splashscreen(

        //toggleDarkMode: _toggleDarkMode,
      ),
    );
  }
}



class StockMarketHomePage extends StatefulWidget {
  final bool isDarkMode;
  //final Function(bool) toggleDarkMode;

  StockMarketHomePage({required this.isDarkMode, });

  @override
  _StockMarketHomePageState createState() => _StockMarketHomePageState();
}

class _StockMarketHomePageState extends State<StockMarketHomePage> {
  int _currentIndex = 0;

  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    // Initialize _pages within initState
    _pages = [
      HomeScreen(),
      WatchlistScreen(),
      Portfolio(),
      Order(),
      Profile(
        isDarkMode: widget.isDarkMode, toggleDarkMode: (bool ) {  },

      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        currentIndex: _currentIndex,
        onTap: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border_rounded),
            label: 'Watchlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.folder),
            label: 'Portfolio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'Order',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}


class HomeScreen extends StatefulWidget {
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [

          IconButton(onPressed: () {}, icon: Icon(Icons.alarm)),
          IconButton(onPressed: (){}, icon: Icon(Icons.notifications)),
          IconButton(onPressed: (){
            Navigator.push(context, MaterialPageRoute(builder: (context)=> StockApp()));
          }, icon: Icon(Icons.search)
          ),

        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: "Stock"),
            Tab(text: "F&O"),
            Tab(text: "Mutual funds"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Stocks(),
          Fao(),
          Mutualfunds(),
        ],
      ),
    );
  }
}



class Stocks extends StatefulWidget {
  _StocksState createState() => _StocksState();
}
class _StocksState extends State<Stocks> with SingleTickerProviderStateMixin{
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.0),
      children: [
        MarketIndices(),
        SizedBox(height: 7.0),
        NewsTicker(),
        SizedBox(height: 7.0),
        MostBought(),
        SizedBox(height: 7.0),
        IpoEvent(),
        Recharge(),
        Subscription(),
        SizedBox(height: 7.0),
        //QuickAccessSlider()




      ],
    );
  }
}


class MarketIndices extends StatefulWidget {
  _MarketIndicesState createState()=> _MarketIndicesState();
}
class _MarketIndicesState extends State<MarketIndices> with SingleTickerProviderStateMixin{


  List<String> selectedIndices = [];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Card(
        child: Column(
          children: [
            ListTile(
              title: TextButton(
                onPressed: () {


                },

                child: Row(
                  children: [
                    Text('Indian Markets'),
                    Icon(Icons.arrow_forward_ios_rounded)
                  ],
                ),
              ),

              trailing: IconButton(
                onPressed: () async {
                  // Navigate to the IndicesPage and wait for the result
                  final List<String> selected = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => IndicesPage(selectedIndices: selectedIndices)),
                  );

                  // Update the selected indices
                  if (selected != null) {

                    setState(() {
                      selectedIndices = selected;
                    });
                  }
                },
                style: IconButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9)
                    )
                ),
                icon: Icon(Icons.edit),
              ),
            ),
            Divider(),
            Column(
              children: [
                Padding(padding: EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 8.0,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> Nifty50()));
                              },
                              child: Chip(
                                label: MarketIndex(
                                  name: 'NIFTY',
                                  value: '23,656.95',
                                  change: '+119.70(+0.51%)',
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(width: 10),
                        Wrap(
                          spacing: 8.0,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> Nifty50()));
                              },
                              child: Chip(
                                label: MarketIndex(
                                  name: 'BANKNIFTY',
                                  value: '23,656.95',
                                  change: '+119.70(+0.51%)',
                                ),
                              ),
                            ),
                          ],
                        ),


                        SizedBox(width: 10),
                        Wrap(
                          spacing: 8.0,
                          children: [
                            InkWell(
                              onTap: () {
                                // Add your onTap logic here
                                Navigator.push(context, MaterialPageRoute(builder: (context)=> Nifty50()));
                              },
                              child: Chip(
                                label: MarketIndex(
                                  name: 'SENSEX',
                                  value: '23,656.95',
                                  change: '+119.70(+0.51%)',
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(width: 10),

                        if (selectedIndices.isNotEmpty)
                          ...selectedIndices.map((index) => Wrap(
                            spacing: 8.0,
                            children: [
                              InkWell(
                                onTap: () {
                                  // Add your onTap logic here
                                  Navigator.push(context, MaterialPageRoute(builder: (context)=> Nifty50()));
                                },
                                child: Chip(
                                  label: MarketIndex(
                                    name: index,
                                    value: '23,656.95',
                                    change: '+119.70(+0.51%)',
                                  ),
                                ),
                              ),
                            ],
                          ),

                          ),
                        SizedBox(
                          width: 5,
                        ),
                        if (selectedIndices.isEmpty)
                          Text("", style: TextStyle(fontSize: 16)),
                      ],
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
      height: 200,
      width: 135,
    );
  }

}

class MarketIndex extends StatelessWidget{

  final String name;
  final String value;
  final String change;


  MarketIndex({required this.name,required this.value,required this.change});


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Text(name,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 12,color: Colors.black)),

        Text(value,style: TextStyle(fontSize: 11,color: Colors.green.shade500)),
        Text(change,style: TextStyle(color: Colors.black,fontSize: 10,)),
      ],
    );
  }
}

class IndicesPage extends StatefulWidget {
  final List<String> selectedIndices;

  IndicesPage({required this.selectedIndices});

  @override
  _IndicesPageState createState() => _IndicesPageState();
}

class _IndicesPageState extends State<IndicesPage> {
  // State for checkboxes
  bool checkboxValue1 = false;
  bool checkboxValue2 = false;
  bool checkboxValue3 = false;
  bool checkboxValue4 = false;

  // List to hold selected items
  List<String> indicesList = ['MIDCPNIFTY', 'FINNIFTY', 'BANKEX', 'NIFTYNXT50'];

  @override
  void initState() {
    super.initState();
    // Preselect checkboxes based on incoming selected indices
    checkboxValue1 = widget.selectedIndices.contains('MIDCPNIFTY');
    checkboxValue2 = widget.selectedIndices.contains('FINNIFTY');
    checkboxValue3 = widget.selectedIndices.contains('BANKEX');
    checkboxValue4 = widget.selectedIndices.contains('NIFTYNXT50');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Indices To Track', style: TextStyle(fontSize: 18)),
        backgroundColor: Colors.black12,
      ),
      body: ListView(
        children: [
          CheckboxListTile(
            value: checkboxValue1,
            onChanged: (bool? value) {
              setState(() {
                checkboxValue1 = value!;
              });
            },
            title: Text('MIDCPNIFTY'),
            subtitle: Text("13066.05  -211.35(-1.59%)"),
          ),
          CheckboxListTile(
            value: checkboxValue2,
            onChanged: (bool? value) {
              setState(() {
                checkboxValue2 = value!;
              });
            },
            title: Text('FINNIFTY'),
            subtitle: Text("23529.75  -329.75(-1.38%)"),
          ),

          CheckboxListTile(
            value: checkboxValue3,
            onChanged: (bool? value) {
              setState(() {
                checkboxValue3 = value!;
              });
            },
            title: Text('BANKEX'),
            subtitle: Text("57292  -1127.43(-1.93%)"),
          ),

          CheckboxListTile(
            value: checkboxValue4,
            onChanged: (bool? value) {
              setState(() {
                checkboxValue4 = value!;
              });
            },
            title: Text('NIFTYNXT50'),
            subtitle: Text("74462.0  -1023.95(-1.59%)"),
          ),

          SizedBox(
            height: 35,
          ),

          ElevatedButton(
            onPressed: () {
              // Collect selected indices
              List<String> selected = [];
              if (checkboxValue1) selected.add('MIDCPNIFTY');
              if (checkboxValue2) selected.add('FINNIFTY');
              if (checkboxValue3) selected.add('BANKEX');
              if (checkboxValue4) selected.add('NIFTYNXT50');

              if(checkboxValue1 || checkboxValue2 ||checkboxValue3||checkboxValue4)
                {

                }
              else{
                print("Select the any two Indices");
              }

              // Pass selected indices back and pop the screen
              Navigator.pop(context, selected);
            },
            child: Text('Save'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7),
                side: BorderSide(color: Colors.black))),
          ),
        ],
      ),
    );
  }
}




class NewsTicker extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(Icons.newspaper,color: Colors.green),
        title: Text("RBI Keeps Rapo Rate unchanged"),
        trailing: Text("2h"),
      ),
    );
  }
}



class MostBought extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      // Your container decoration remains the same
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        children: [
          ListTile(
            title: Text("Most BUY "),
            subtitle: Text("Most buy stocks on NEO"),
            trailing: Icon(Icons.shopping_bag_outlined),
          ),
          _buildMostBoughtGride(),
        ],
      ),
    );
  }

  Widget _buildMostBoughtGride() {
    return Padding(
      padding: EdgeInsets.all(5.0),
      child: GridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        children: [
          // Pass the image URLs for each stock here
          _buildStockCard(
              'IRFC',
              '179.00',
              '+2.30(+1.30)',
              'https://companieslogo.com/img/orig/IRFC.NS-6323c6d6.png'),
          _buildStockCard(
              'IDEA',
              '15.08',
              '+2.30(+2.90)',
              'https://companieslogo.com/img/orig/IDEA.NS-39322303.png'),
          _buildStockCard(
              'YESBANK',
              '24.00',
              '+0.30(+1.01)',
              'https://companieslogo.com/img/orig/YESBANK.NS-2321206f.png'),
          _buildStockCard(
              'TATAMOTORS',
              '970.00',
              '+7.30(+0.65)',
              'tata.png')
        ],
      ),
    );
  }

  // Modified function to accept an imageUrl string
  Widget _buildStockCard(String title, String value, String change, String imageUrl) {
    return Card(
      margin: EdgeInsets.all(5.0),
      child: Padding(
        padding: EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // This new CircleAvatar handles loading and errors
            CircleAvatar(
              radius: 20,
              backgroundColor: Colors.grey.shade200, // A background color for the avatar
              child: ClipOval(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  width: 40,
                  height: 40,
                  // Shows a loading indicator while the image is fetching
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 2.0,
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  // Shows an icon if the image fails to load
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.business, color: Colors.grey.shade400);
                  },
                ),
              ),
            ),
            Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text(value, style: TextStyle(fontSize: 15, color: Colors.black)),
            Text(change, style: TextStyle(fontSize: 15, color: Colors.green)),
          ],
        ),
      ),
    );
  }
}


class Recharge extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(6.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                  title: Text("Adds Funds to Trading Balance"),
                  trailing: Icon(Icons.savings)
              ),
              Divider(thickness: 1.5,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> FundPage()));
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,shape: RoundedRectangleBorder(

                      borderRadius: BorderRadius.circular(5)
                      )),
                      child: Center(
                        child: Text('ADD FUNDS',style: TextStyle(color: Colors.black),),
                      ),
                    ),
                    width: 350,
                  )

                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}



class Subscription extends StatefulWidget{
  _SubcriptionState createState() => _SubcriptionState();

}
class _SubcriptionState  extends State<Subscription> with SingleTickerProviderStateMixin{

  @override
  Widget build(BuildContext context) {
    return Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: Icon(Icons.lock),
              title: Text("Subscription Plan "),
              subtitle: Text("Check out Spical Plan and Enjoy "),
              trailing: ElevatedButton(
                onPressed: (){
                },
                child: Text("Explore"),
                style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(9),
                        side: BorderSide(color: Colors.blue)
                    )
                ),
              ),
            )
          ],
        )
    );
  }
}
class IpoEvent extends StatefulWidget {
  _IpoEventState createState() => _IpoEventState();

}
class _IpoEventState extends State<IpoEvent> with SingleTickerProviderStateMixin{

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),

        child: Padding(
          padding: EdgeInsets.all(6.0),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ListTile(
                    title: Text("Poduct & Tools"),
                    trailing: Icon(Icons.gavel_rounded)
                ),
                Divider(thickness: 1.5,),
                _buildMostBoughtGride(),
              ]
          ),
        )
    );
  }
  Widget _buildMostBoughtGride(){
    return Padding(
      padding: EdgeInsets.all(5.0),
      child: GridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        crossAxisCount: 4,

        children: [
          _buildCard(IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>IpoPage()));
          }, icon:Icon(Icons.campaign_outlined)),"IPO"),
          _buildCard(IconButton(onPressed: () {

          }, icon:Icon(Icons.label)),"Pay later"),
          _buildCard(IconButton(onPressed: () {}, icon:Icon(FontAwesomeIcons.tree)),"SIP"),
          _buildCard(IconButton(onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (context)=>Etf()));
          }, icon:Icon(FontAwesomeIcons.solidLifeRing)),"ETF")
        ],
      ),
    );
  }

  Widget _buildCard(IconButton iconData,String text, ){
    return Card(
      margin: EdgeInsets.all(3.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          iconData,
          Text(
            text,
            style: TextStyle(fontSize: 12),

          ),
        ],
      ),
    );
  }
}








class Fao  extends StatefulWidget{
  _FaoState createState() => _FaoState();
}
class _FaoState extends State<Fao> with SingleTickerProviderStateMixin{
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16.0),
      children: [
        MarketIndicess(),
        Fii(),
        IndexOp(),
        SizedBox(height: 10),
        Commodities(),
        SizedBox(
          height: 10,
        ),
        FaoTools(),


      ],
    );
  }

}

class MarketIndicess extends StatefulWidget {
  const MarketIndicess({super.key});

  @override
  State<MarketIndicess> createState() => _MarketIndicessState();
}

class _MarketIndicessState extends State<MarketIndicess> {

  List<String> selectedIndices = [];
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            title: TextButton(
              onPressed: () {},

              child: Row(
                children: [
                  Text('Indian Markets'),
                  Icon(Icons.arrow_forward_ios_rounded)
                ],
              ),
            ),

            trailing: IconButton(
              onPressed: ()
              async {
                // Navigate to the IndicesPage and wait for the result
                final List<String> selected = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => IndicesPage(selectedIndices: selectedIndices)),
                );

                // Update the selected indices
                if (selected != null) {
                  setState(() {
                    selectedIndices = selected;
                  });
                }
              },
              style: IconButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9)
                  )
              ),
              icon: Icon(Icons.edit),
            ),
          ),
          Divider(),
          Column(
            children: [
              Padding(padding: EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Wrap(
                        spacing: 8.0,
                        children: [
                          InkWell(
                            onTap: () {
                              // Add your onTap logic here
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> Nifty50()));
                            },
                            child: Chip(
                              label: MarketIndex(
                                name: 'NIFTY',
                                value: '23,656.95',
                                change: '+119.70(+0.51%)',
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 10),
                      Wrap(
                        spacing: 8.0,
                        children: [
                          InkWell(
                            onTap: () {
                              // Add your onTap logic here
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> Nifty50()));
                            },
                            child: Chip(
                              label: MarketIndex(
                                name: 'BANKNIFTY',
                                value: '23,656.95',
                                change: '+119.70(+0.51%)',
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 10),
                      Wrap(
                        spacing: 8.0,
                        children: [
                          InkWell(
                            onTap: () {
                              // Add your onTap logic here
                              Navigator.push(context, MaterialPageRoute(builder: (context)=> Nifty50()));
                            },
                            child: Chip(
                              label: MarketIndex(
                                name: 'SENSEX',
                                value: '23,656.95',
                                change: '+119.70(+0.51%)',
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(width: 10),

                      if (selectedIndices.isNotEmpty)
                        ...selectedIndices.map((index) => Wrap(
                          spacing: 8.0,
                          children: [
                            InkWell(
                              onTap: () {
                                // Add your onTap logic here
                                print("Chip tapped!");
                              },
                              child: Chip(
                                label: MarketIndex(
                                  name: 'BANKNIFTY',
                                  value: '23,656.95',
                                  change: '+119.70(+0.51%)',
                                ),
                              ),
                            ),
                          ],
                        ),
                        ),

                      if (selectedIndices.isEmpty)
                        Text("", style: TextStyle(fontSize: 16)),


                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}


class Commodities extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        children: [
          const ListTile(
            title: Text("Commodities "),
            subtitle: Text("Nearest Future Expiry Price"),
            trailing: Icon(Icons.shopping_bag_outlined),
          ),
          _buildMostBoughtGride(),
        ],
      ),
    );
  }

  Widget _buildMostBoughtGride() {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        children: [
          // Using more specific icons for each commodity
          _buildStockCard(
              'Crude Oil',
              '6220.00',
              '-143.00(+2.25%)',
              const FaIcon(FontAwesomeIcons.oilWell, color: Colors.black54, size: 28)),
          _buildStockCard(
              'Natural Gas',
              '178.10',
              '-1.30(+0.90%)',
              const FaIcon(FontAwesomeIcons.fireFlameSimple, color: Colors.orange, size: 28)),
          _buildStockCard(
              'Gold',
              '71,685.00',
              '-504.00(+0.70%)',
              const FaIcon(FontAwesomeIcons.coins, color: Colors.amber, size: 28)),
          _buildStockCard(
              'Silver',
              '83344.00',
              '-1595.00(-1.76%)',
              FaIcon(FontAwesomeIcons.gem, color: Colors.grey.shade600, size: 28)),
        ],
      ),
    );
  }

  // --- MODIFIED WIDGET ---
  Widget _buildStockCard(String title, String value, String change, FaIcon icon) {
    return Card(
      margin: const EdgeInsets.all(5.0),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround, // Added for better spacing
          children: [
            // Icon is now added to the column here
            icon,

            // Added a SizedBox for spacing between the icon and text
            const SizedBox(height: 10),

            Text(title,
                style:
                const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text(value,
                style: const TextStyle(fontSize: 13, color: Colors.black)),
            Text(change, style: const TextStyle(fontSize: 13, color: Colors.red)),
          ],
        ),
      ),
    );
  }
}


class Fii extends StatefulWidget {
  @override
  State<Fii> createState() => _FiiState();
}
class _FiiState extends State<Fii> {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(onPressed: () {

          }, icon: Icon(Icons.person),),
          Text('FII/DII'),
          const VerticalDivider(
            color: Colors.red,
            thickness: 2, // Thickness of the line
            width: 20,    // Space around the divider
            indent: 10,   // Top spacing
            endIndent: 10, // Bottom spacing
          ),
          IconButton(onPressed: () {}, icon: FaIcon(FontAwesomeIcons.earth)),
          Text('GLOBAL'),
          const VerticalDivider(
            color: Colors.red,
            thickness: 2, // Thickness of the line
            width: 20,    // Space around the divider
            indent: 10,   // Top spacing
            endIndent: 10, // Bottom spacing
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.pie_chart)),
          Text('SECTOR'),
        ],
      ),
    );
  }
}

class IndexOp extends StatefulWidget {
  @override
  State<IndexOp> createState() => _IndexOpState();
}

class _IndexOpState extends State<IndexOp> {
  @override
  Widget build(BuildContext context) {
    return Card(
        child: Column(
          children: [
            ListTile(
              title: Text("Index Option Chain"),
              trailing: Icon(FontAwesomeIcons.chain),
            ),
            Divider(),
            Padding(padding: EdgeInsets.all(8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ElevatedButton(onPressed: () {}, child:Text("SENSEX",style: TextStyle(color: Colors.black)),
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: BorderSide(color: Colors.black)
                          )
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(onPressed: () {}, child:Text("NIFTY",style: TextStyle(color: Colors.black)),
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: BorderSide(color: Colors.black)
                          )
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(onPressed: () {}, child:Text("BANKNIFTY",style: TextStyle(color: Colors.black)),
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: BorderSide(color: Colors.black)
                          )
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(onPressed: () {}, child:Text("NIFTYNXT50",style: TextStyle(color: Colors.black)),
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: BorderSide(color: Colors.black)
                          )
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(onPressed: () {}, child:Text("MIDCPNIFTY",style: TextStyle(color: Colors.black)),
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: BorderSide(color: Colors.black)
                          )
                      ),

                    ),
                    SizedBox(width: 10),
                    ElevatedButton(onPressed: () {}, child:Text("FINNIFTY",style: TextStyle(color: Colors.black)),
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: BorderSide(color: Colors.black)
                          )
                      ),
                    ),
                    SizedBox(width: 10),
                    ElevatedButton(onPressed: () {

                    }, child:Text("BANKEX",style: TextStyle(color: Colors.black),),
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                              side: BorderSide(color: Colors.black)
                          )
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        )
    );
  }
}

class FaoTools extends StatefulWidget {
  const FaoTools({super.key});

  @override
  State<FaoTools> createState() => _FaoToolsState();
}

class _FaoToolsState extends State<FaoTools> {
  @override
  Widget build(BuildContext context) {
    return Container(
        child: Padding(
          padding: EdgeInsets.all(6.0),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                _buildMostBoughtGride(),
              ]
          ),
        )
    );
  }
  Widget _buildMostBoughtGride(){
    return Container(
      child: GridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        crossAxisCount: 4,

        children: [

          _buildsCard(IconButton(onPressed: () {
            Navigator.defaultRouteName;
          }, icon: Icon(Icons.flash_on)),"Trade"),
          _buildsCard(IconButton(onPressed: () {}, icon:Icon(FontAwesomeIcons.chessKing)),"Strategy"),
          _buildsCard(IconButton(onPressed: () {}, icon:Icon(FontAwesomeIcons.bucket)),"Busket"),
          _buildsCard(IconButton(onPressed: () {}, icon:Icon(FontAwesomeIcons.gofore)),"Senibull")
        ],
      ),

    );
  }

  Widget _buildsCard(IconButton button,String text ){
    return Card(
      margin: EdgeInsets.all(4),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          button,
          Text(
            text,
            style: TextStyle(fontSize: 13),
          ),

        ],
      ),
    );
  }
}
class Mutualfunds extends StatefulWidget{
  @override
  _MutualfundsState   createState() => _MutualfundsState();


}

class _MutualfundsState extends State<Mutualfunds> with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        PopularFunds(),
        Collection(),
        Collections(),
        SizedBox(height: 10),
        AllMf()
      ],
    );
  }
}

class PopularFunds extends StatefulWidget {
  @override
  _PopularFunds createState () => _PopularFunds();
}
class _PopularFunds extends State<PopularFunds> with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Featured Funds Row
          Row(
            children: [
              FundCard(
                title: 'SBI Contra Fund',
                subtitle: 'Equity • Value Oriented',
                minSip: '₹500',
                rating: 5,
                returns: '+23.66%',
                icon: Icons.account_balance_wallet,
              ),
              SizedBox(width: 8),
              FundCard(
                title: 'HDFC Flexi Fund',
                subtitle: 'Equity • Large Cap',
                minSip: '₹100',
                rating: 4.5,
                returns: '+18.45%',
                icon: Icons.pie_chart,
              ),
            ],
          ),
          SizedBox(height: 20),

          // "Just launched" Section
          Text(
            'Just launched',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    // Navigate to CalculateSip screen
                    /*
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CalculateSip()),
                    );
                    
                     */
                  },
                  child: Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.bar_chart,
                            size: 25,
                            color: Colors.green,
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Calculate SIP\nreturns',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    // Navigate to NewFundOffer screen
                    /*
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => NewFundOffer()),
                    );

                     */
                  },
                  child: Card(
                    elevation: 4,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.campaign,
                            size: 30,
                            color: Colors.green,
                          ),
                          SizedBox(
                            width: 12,
                          ),
                          Text(
                            'New Fund\nOffer (NFO)',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 20),

          // "Collections to get you started" Section
          Text(
            'Collections to get you started',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),



        ],
      ),
    );
  }
}


class FundCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String minSip;
  final double rating;
  final String returns;
  final IconData icon;

  FundCard({
    required this.title,
    required this.subtitle,
    required this.minSip,
    required this.rating,
    required this.returns,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, color: Colors.blue),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              SizedBox(height: 4),
              Text(subtitle, style: TextStyle(color: Colors.grey)),
              SizedBox(height: 8),
              Text('Min. SIP amount: $minSip'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.yellow, size: 18),
                      Text(rating.toString()),
                    ],
                  ),
                  Text(
                    returns,
                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryIcon extends StatelessWidget {
  final String label;
  final IconData icon;

  CategoryIcon({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.blue[50],
          child: Icon(icon, size: 30, color: Colors.blue),
        ),
        SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
      ],
    );
  }
}

class Collection extends StatefulWidget {


  @override
  State<Collection> createState() => _CollectionState();
}

class _CollectionState extends State<Collection> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TextButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Highreturn()));
        },
          child: CollectionItem(icon: Icons.trending_up, label: 'High return'),
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(),

          ),
        ),
        TextButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=> SIPwith()));
        },
          child: CollectionItem(icon: Icons.money_rounded, label: 'Top rated'),
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(),

          ),
        ),
        TextButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=> Indexfunds()));
        },
          child:CollectionItem(icon: Icons.savings, label: 'Index funds'),
          style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder()
          ),
        )
      ],
    );
  }
}

class CollectionItem extends StatelessWidget {
  final IconData icon;
  final String label;

  CollectionItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: 15),
        Icon(icon, size: 40,color: Colors.black,),
        SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 12,color: Colors.black)),
      ],
    );
  }
}

class Collections extends StatefulWidget {


  @override
  State<Collections> createState() => _CollectionsState();
}

class _CollectionsState extends State<Collections> {
  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        TextButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Largecap()));
        },
          child: CollectionItems(icon: Icons.apartment, label: 'Large Cap'),
          style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder()
          ),
        ),
        TextButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Miscap()));
        },
          child: CollectionItems(icon: Icons.business_center, label: 'Mid Cap'),
          style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder()
          ),
        ),
        TextButton(onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (context)=>Smallcap()));
        },
          child: CollectionItems(icon: Icons.storefront, label: 'Small Cap'),
          style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder()
          ),
        ),

      ],
    );
  }
}

class CollectionItems extends StatelessWidget {
  final IconData icon;
  final String label;

  CollectionItems({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 15),
        Icon(icon, size: 40,color: Colors.black,),
        SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 12,color: Colors.black)),
      ],
    );
  }
}

class AllMf extends StatefulWidget {
  const AllMf({super.key});

  @override
  State<AllMf> createState() => _AllMfState();
}

class _AllMfState extends State<AllMf> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('All Mutual Funds', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('3Y Return', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          _buildListTile("Kotak Fund", "Equity Sectoral/Thematic", "44.02%", avatarText: "S",imageUrl: 'assets/images/Kotak.png'),
          Divider(),
          _buildListTile("HSBC MidCap Fund", "Equity", "27.35%", avatarText: "H",imageUrl: 'assets/images/hsbc.jpg'),
          Divider(),
          _buildListTile("JM Flexicap Cap Fund", "Equity", "27.04%",avatarText: "Q",imageUrl: 'assets/images/jm.jpg'),
          Divider(),
          _buildListTile("LIC Small Cap Fund", "Equity Small Cap","29.41%",avatarText: "N",imageUrl: 'assets/images/lic.png'),
          Divider(),
          _buildListTile("Bandhan Small Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/bandhan.jpg'),
          Divider(),
          _buildListTile("Parag Parikh Flexi Cap Fund", "Equity Felxi Cap","17.49%",avatarText: "P",imageUrl: 'assets/images/Pp.jpg'),
          Divider(),
          _buildListTile("360 ONE FlexiCap Fund", "Equity Felxi Cap","NA",avatarText: "P",imageUrl: 'assets/images/360one.png'),
          Divider(),


        ],
      ),
    );
  }

  Widget _buildListTile(
      String fundname,
      String mu,
      String mfreturn,
      {String? avatarText, String? imageUrl}
      ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey, // Background color for fallback
        backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
        child: imageUrl == null
            ? (avatarText != null
            ? Text(
          avatarText,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        )
            : Icon(Icons.account_balance))
            : null, // Avoid child if image is set
      ),
      title: Text(fundname),
      subtitle: Text(mu),
      trailing: Text(mfreturn),
    );
  }

}






 // Required for number formatting

// --- DATA MODEL ---
// This is the missing class definition that caused the error.
class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  // 1. STATE MANAGEMENT: A list to hold the stock symbols.
  final List<String> _watchlistItems = ['Reliance', 'Infosys', 'Tcs'];
  final TextEditingController _textController = TextEditingController();

  // 2. ADD FUNCTION: Method to add a new stock to the list.
  void _addStock() {
    final String newStock = _textController.text.trim().toUpperCase();
    if (newStock.isNotEmpty && !_watchlistItems.contains(newStock)) {
      // Use setState to update the UI when the list changes.
      setState(() {
        _watchlistItems.add(newStock);
      });
      _textController.clear(); // Clear the input field
    }
  }

  // 3. REMOVE FUNCTION: Method to remove a stock from the list.
  void _removeStock(int index) {
    setState(() {
      _watchlistItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Watchlist'),
      ),
      body: Column(
        children: [


          // 4. INPUT UI: A section to add new stocks.
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    decoration: const InputDecoration(
                      labelText: 'Enter Stock Symbol (e.g., MSFT)',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addStock(), // Allow submitting with the keyboard
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addStock,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ),

          // 5. DISPLAY UI: The list of stocks.
          Expanded(
            child: ListView.builder(
              itemCount: _watchlistItems.length,
              itemBuilder: (context, index) {
                final stock = _watchlistItems[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: ListTile(
                    title: Text(
                      stock,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    // In a real app, you would fetch and display the price here.
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          '--.--', // Placeholder for price
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(width: 15),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () => _removeStock(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class StockIndexCard extends StatelessWidget {
  final String title;
  final String value;
  final String change;
  final String percentage;
  final bool isNegative;

  StockIndexCard({
    required this.title,
    required this.value,
    required this.change,
    required this.percentage,
    this.isNegative = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              color: isNegative ? Colors.red : Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "$change ($percentage)",
            style: TextStyle(
              fontSize: 12,
              color: isNegative ? Colors.red : Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}

class NavigationTab extends StatelessWidget {
  final String title;
  final IconData icon;

  NavigationTab({required this.title, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue),
        SizedBox(height: 4),
        Text(
          title,
          style: TextStyle(color: Colors.blue),
        ),
      ],
    );
  }
}



















class Portfolio extends StatefulWidget {
  @override
  _PortfolioState createState() => _PortfolioState();
}

class _PortfolioState extends State<Portfolio>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          Icon(Icons.search, color: Colors.black),
          SizedBox(width: 16),
          Icon(Icons.more_vert, color: Colors.black),
          SizedBox(width: 16),
        ],
        title: Text('Portfolio', style: TextStyle(color: Colors.black)),
      ),
      body: Column(
        children: [
          // Tab Bar
          TabBar(
            controller: _tabController,
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.black,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Equity'),
              Tab(text: 'Mutual Funds'),
            ],
          ),
          // Portfolio Summary
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '₹8,128',
                    style: TextStyle(
                        fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Overall Gain ₹100.97 (+1.26%)',
                    style: TextStyle(color: Colors.green),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Invested Value ₹8,028',
                    style: TextStyle(color: Colors.black54),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Today\'s Gain ₹0.00 (+0.00%)',
                    style: TextStyle(color: Colors.green),
                  ),
                ],
              ),
            ),
          ),
          // Investment Categories
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 18),
              children: [
                investmentTile('Equity', '₹8,028', '₹8,128', Colors.blue) ,
                SizedBox(height: 16),
                investmentTile('Mutual Funds', 'Start SIP with just ₹500', '', Colors.orange),
                SizedBox(height: 16),
                investmentTile('SGB', 'Start investing in Gold', '', Colors.yellow[800]!),
              ],
            ),
          ),
        ],
      ),
      // Bottom Navigation Bar

    );
  }

  // Reusable Investment Category Tile
  Widget investmentTile(String title, String subtitle, String value, Color color) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 1,
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Icon(Icons.bar_chart, color: Colors.white),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(subtitle),
              ],
            ),
          ),
          if (value.isNotEmpty) ...[
            Text(
              value,
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ]
        ],
      ),
    );
  }
}


class Order extends StatefulWidget {
  _OrderState createState() => _OrderState();
}
class _OrderState extends State<Order> with SingleTickerProviderStateMixin{

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: Text("Order",style: TextStyle(fontWeight: FontWeight.bold),),
            actions: [
              IconButton(onPressed: (){}, icon: Icon(Icons.search_sharp)),

            ],
            bottom: const TabBar(
                tabs:< Widget>[
                  Tab(
                    text: "Order",
                  ),
                  Tab(
                    text: "Position",
                  ),
                  Tab(
                    text: "GTT",
                  ),
                  Tab(
                    text: "Baskets",
                  )
                ]


            ),
          ),
        )
    );
  }



}


class Profile extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) toggleDarkMode;

  Profile({required this.isDarkMode, required this.toggleDarkMode});

  _ProfileState createState() => _ProfileState();
}

class _ProfileState extends State<Profile> with SingleTickerProviderStateMixin{

  @override
  Widget build(BuildContext context){
    return Scaffold(
        appBar: AppBar(
          title: Text('Your Account',style: TextStyle(fontWeight: FontWeight.bold),),
          actions: [
            IconButton(onPressed: (){
              /*
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context)=>ProfilePage())
              );

               */
            },
                icon: Icon(Icons.account_circle_outlined))
          ],
        ),
        body:ListView(
          padding:EdgeInsets.all(16.0),
          children: [
            AccountPage(),
            SizedBox(height:50),
            Accountt(),
            SizedBox(height: 5),

          ],
        )
    );
  }
}




class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3), // changes position of shadow
            ),
          ],
        ),
        child:Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("Parsaniya Akash",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                SizedBox(width:60),
                CircleAvatar(
                  radius: 35,
                ),

              ],
            ),
          ],
        )


    );
  }
}

class Accountt extends StatefulWidget {


  @override
  State<Accountt> createState() => _AccounttState();
}

class _AccounttState extends State<Accountt> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Account",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
          Divider(),
          ListTile(
            title: Text("Funds"),
            trailing: Icon(Icons.currency_rupee),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> FundPage()));
            },
          ),
          Divider(),
          ListTile(
            title: Text("Profile"),
            trailing: Icon(Icons.person),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> Account()));
            },
          ),


          Divider(),
          ListTile(
            title: Text("App code"),
            trailing: Icon(Icons.lock_open),
            onTap: (){

            },
          ),





          Divider(),
          ListTile(
            title: Text("Settings"),
            trailing: Icon(Icons.settings),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> Sett()));
            },
          ),

          Divider(),
          ListTile(
            title: Text("Connacted App"),
            trailing: Icon(Icons.apps),
            onTap: (){

            },
          ),

          Divider(),
          ListTile(
            title: Text("Console"),
            trailing: Icon(Icons.circle_outlined),
            onTap: (){

            },
          ),
          Divider(),
          ListTile(
              title: Text("Logout"),
              trailing: Icon(FontAwesomeIcons.powerOff),
              onTap: (){
                showDialog(
                    context: context,
                    builder: (context) {
                      return Container(
                        width: 50,
                        height: 50,
                        child: AlertDialog(
                            title: const Text('Logout'),
                            content: const Text('Are you want to logout'),
                            actions: <Widget>[
                              TextButton(
                                onPressed: () => Navigator.pop(context, 'Cancel'),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(context, 'OK'),
                                child: const Text('OK'),
                              ),
                            ]
                        ),
                      );
                    });
              }
          ),
          Divider(),


          SizedBox(
            height: 10,
          ),

          Text("Support",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
          SizedBox(
            height: 5,
          ),
          Divider(),
          ListTile(
            title: Text("User Manual"),
            trailing: Icon(Icons.info_outline),
            onTap: (){

            },
          ),
          Divider(),
          ListTile(
            title: Text("Conact"),
            trailing: Icon(Icons.call),
            onTap: (){
              //Navigator.push(context, MaterialPageRoute(builder: (context)=>AboutPage()));
            },
          ),
          Divider(),
          SizedBox(
            height: 10,
          ),


          Text("Other",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
          SizedBox(
            height: 5,
          ),
          Divider(),
          ListTile(
            title: Text("Invite Frinds"),
            trailing: Icon(Icons.add),
            onTap: (){

            },
          ),
          Divider(),
          ListTile(
            title: Text("Licenses"),
            trailing: Icon(Icons.note_add),
            onTap: (){

            },
          ),
          Divider(),


        ],
      ),
    );
  }
}

