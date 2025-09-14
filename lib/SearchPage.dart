import 'package:flutter/material.dart';
import 'dart:convert'; // For JSON decoding
import 'package:flutter/services.dart'; // For rootBundle



class Stock {
  final String name;
  final String symbol;
  final double price;
  final double open;
  final double close;
  final double high;
  final double low;
  final List<Map<String, dynamic>> buyers;
  final List<Map<String, dynamic>> sellers;

  Stock({
    required this.name,
    required this.symbol,
    required this.price,
    required this.open,
    required this.close,
    required this.high,
    required this.low,
    required this.buyers,
    required this.sellers,
  });

  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      name: json['name'],
      symbol: json['symbol'],
      price: json['price'].toDouble(),
      open: json['open'].toDouble(),
      close: json['close'].toDouble(),
      high: json['high'].toDouble(),
      low: json['low'].toDouble(),
      buyers: List<Map<String, dynamic>>.from(json['buyers']),
      sellers: List<Map<String, dynamic>>.from(json['sellers']),
    );
  }
}

class StockApp extends StatefulWidget {
  @override
  _StockAppState createState() => _StockAppState();
}

class _StockAppState extends State<StockApp> {
  int _selectedIndex = 0;
  Stock? _selectedStock;
  List<Stock> allStocks = [];
  List<Stock> filteredStocks = [];
  String query = '';

  @override
  void initState() {
    super.initState();
    loadJsonData();
  }

  Future<void> loadJsonData() async {
    try {
      final String response = await rootBundle.loadString('assets/data.json');
      final List<dynamic> data = json.decode(response);

      setState(() {
        allStocks = data.map((json) => Stock.fromJson(json)).toList();
        filteredStocks = allStocks;
      });
    } catch (e) {
      print('Error loading JSON: $e');
    }
  }

  void updateSearchResults(String input) {
    setState(() {
      query = input;
      filteredStocks = allStocks
          .where((stock) =>
      stock.name.toLowerCase().contains(query.toLowerCase()) ||
          stock.symbol.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  void selectStock(Stock stock) {
    setState(() {
      _selectedStock = stock;
      _selectedIndex = 1; // Switch to the details view
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Stock Search App'),
      ),
      body: _selectedIndex == 0
          ? buildSearchPage()
          : buildStockDetailsPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'Details',
          ),
        ],
      ),
    );
  }

  Widget buildSearchPage() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: updateSearchResults,
            decoration: InputDecoration(
              hintText: 'Search for the ETF',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
        ),
        Expanded(
          child: filteredStocks.isNotEmpty
              ? ListView.builder(
            itemCount: filteredStocks.length,
            itemBuilder: (context, index) {
              final stock = filteredStocks[index];
              return ListTile(
                title: Text(stock.name),
                subtitle: Text('Symbol: ${stock.symbol}'),
                trailing: Text(
                  '₹${stock.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                onTap: () => selectStock(stock),
              );
            },
          )
              : Center(
            child: Text(
              'No results found!',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildStockDetailsPage() {
    if (_selectedStock == null) {
      return Center(
        child: Text(
          'No stock selected.',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _selectedStock!.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Symbol: ${_selectedStock!.symbol}',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              'Price: ₹${_selectedStock!.price.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 20,
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Open: ₹${_selectedStock!.open.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              'Close: ₹${_selectedStock!.close.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              'High: ₹${_selectedStock!.high.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              'Low: ₹${_selectedStock!.low.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    // Simulate Buy action
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Buy Stock'),
                        content: Text('Buying ${_selectedStock!.name}'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text('Buy'),
                ),
                SizedBox(width: 20),
                VerticalDivider(color: Colors.black),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    // Simulate Sell action
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: Text('Sell Stock'),
                        content: Text('Selling ${_selectedStock!.name}'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Close'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: Text('Sell'),
                ),
              ],
            ),

            Text('Top 5 Buyers:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            ..._selectedStock!.buyers.map((buyer) => ListTile(
              title: Text('${buyer['name']}'),
              subtitle: Text('Quantity: ${buyer['quantity']}'),
            )),

            Text('Top 5 Sellers:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            ..._selectedStock!.sellers.map((seller) => ListTile(
              title: Text('${seller['name']}'),
              subtitle: Text('Quantity: ${seller['quantity']}'),
            )),
          ],
        ),
      ),
    );
  }
}
