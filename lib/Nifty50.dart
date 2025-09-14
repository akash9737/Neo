import 'package:flutter/material.dart';

class Nifty50 extends StatefulWidget {
  const Nifty50({super.key});

  @override
  State<Nifty50> createState() => _Nifty50State();
}

class _Nifty50State extends State<Nifty50> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('NIFTY', style: TextStyle(fontSize: 16)),
              Row(
                children: [
                  Text('25,139.70', style: TextStyle(color: Colors.green)),
                  SizedBox(width: 10),
                  Text(
                    '+87.35 (+0.35%)',
                    style: TextStyle(color: Colors.green, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildRow("Open", "25,024.08"),
                      SizedBox(width: 25),
                      _buildRow("High", "25,073.08"),
                      SizedBox(width: 30),
                      _buildRow("Low", "24,973.08")
                    ],
                  ),

                  Divider(),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildRow("Close", "25,010.08")
                    ],
                  )
                ],
              ),
            ),
            Divider(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Stock name', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('Price/Change', style: TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                children: [

                  _buildListItem("ADANIENT", "Adani Enterprice Limited", "7109.90", "+209.90 (+3.04%)"),
                  _buildListItem("ADANIPORT", "Adani Port & Sez Ltd", "1760.00", "+46.50 (+2.71%)"),
                  _buildListItem("APOLLOHOSP", "Apollo Hospitals Ltd", "5816.35", "+113.00 (+1.98%)"),
                  _buildListItem("ASIANPAINT", "Asian Paints","3450.50", "+8.50 (+1.71%)"),
                  _buildListItem("AXISBANK", "Axis Bank", "6887.35", "+110.90 (+1.64%)"),
                  _buildListItem("BAJAJ-AUTO", "Bajaj Auto Ltd", "1745.40", "+25.95 (+1.51%)"),
                  _buildListItem("BAJAJFINSV", "Bajaj Finserv Ltd.", "2804.15", "+39.80 (+1.44%)"),
                  _buildListItem("BAJFINANCE", "Bajaj Finance Limited", "10776.55", "+119.80 (+1.12%)"),
                  _buildListItem("BHARTIARTL", "Bharti Airtel Limited", "7109.90", "+209.90 (+3.04%)"),
                  _buildListItem("BPCL", "Bharat Petroleum", "1760.00", "+46.50 (+2.71%)"),
                  _buildListItem("BRITANNIA", "Britannia Industries Ltd", "5816.35", "+113.00 (+1.98%)"),
                  _buildListItem("CIPLA", "Cipla Ltd", "505.80", "+8.50 (+1.71%)"),
                  _buildListItem("COALINDIA", "Coal India Ltd.", "6887.35", "+110.90 (+1.64%)"),
                  _buildListItem("DIVISLAB", "Divi S Laboratories Ltd", "1745.40", "+25.95 (+1.51%)"),
                  _buildListItem("DRREDDY", "Dr. Reddy S Laboratories", "2804.15", "+39.80 (+1.44%)"),
                  _buildListItem("EICHERMOT", "Eicher Moters Ltd.", "10776.55", "+119.80 (+1.12%)"),
                  _buildListItem("GRASIM", "Grasim Industries Ltd", "2668.75", "+119.80 (+1.12%)"),
                  _buildListItem("INFY", "Infosys Ltd", "2804.15", "+39.80 (+1.44%)"),
                  _buildListItem("JSW STEEL", "Jsw Steel Ltd.", "10776.55", "+119.80 (+1.12%)"),
                  _buildListItem("RELIANCE", "Reliance Industries Ltd", "3051.25", "+53.80 (+1.67%)"),

                ],
              ),
            ),

          ],

        )
    );
  }

  Widget _buildListItem(String stockName, String companyName, String price, String change) {
    return ListTile(
      leading: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(stockName, style: TextStyle(fontWeight: FontWeight.bold)),
          Text(companyName, style: TextStyle(fontSize: 12)),
        ],
      ),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(price, style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
          Text(change, style: TextStyle(color: Colors.green, fontSize: 12)),
        ],
      ),
      onTap: () {},
    );
  }


  Widget _buildRow( String label ,String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 16.0,
            ),
          ),
        ],
      ),
    );
  }
}

