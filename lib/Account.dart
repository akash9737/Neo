import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile '),
        backgroundColor: Colors.black12,
      ),
      body: SingleChildScrollView(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(height:10),

              SizedBox(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 10),
                      CircleAvatar(
                        radius:55,
                        backgroundImage: NetworkImage('https://www.example.com/avatar.jpg'),

                      ),
                      SizedBox(height: 3),
                      Text(
                        'Parsaniya Akash M',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'akash.gmail.com',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey[600],
                        ),
                      ),
                      SizedBox(height: 5)
                    ],

                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                          side: BorderSide(color: Colors.black26)
                      )
                  ),
                ),
                width: 350,
              ),



              SizedBox(height: 10),

              SizedBox(
                child: ElevatedButton(onPressed: ( ){

                } ,
                  child:ListTile(
                    leading: Icon(Icons.security),
                    title: Text("Demat Account Details"),
                    subtitle: Text("BO ID for CDSL TPIN authorisation And IPO Application"),

                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )
                  ),
                ),
                width: 350,
              ),
              SizedBox(
                height: 15,

              ),

              SizedBox(
                child:  ElevatedButton(onPressed: () {

                },
                  child: ListTile(
                    leading: Icon(Icons.person),
                    title: Text("Personal Detail"),
                    subtitle: Text("Mobile, Email, Address"),


                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )

                  ),


                ),
                width: 350,
              ),
              SizedBox(
                height: 15,
              ),

              SizedBox(
                child:ElevatedButton(onPressed: () {
                  },
                  child: ListTile(
                    leading: Icon(Icons.account_balance),
                    title: Text("Bank Account"),
                    subtitle: Text("Add or Edit  Bank Detail"),

                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )

                  ),

                ),
                width: 350,
              ),
              SizedBox(
                height: 15,
              ),

              SizedBox(
                child: ElevatedButton(onPressed: () {


                },
                  child: ListTile(
                    leading: Icon(Icons.candlestick_chart_outlined),
                    title: Text("Managed Segment"),
                    subtitle: Text("Features & Options"),
                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )

                  ),


                ),
                height: 80,
                width: 350,
              ),
              SizedBox(
                height: 15,
              ),
              SizedBox(
                child: ElevatedButton(onPressed: () {


                },
                  child: ListTile(
                    leading: Icon(Icons.person_add_alt_1_rounded),
                    title: Text("Nominee "),
                    subtitle: Text("Nominee Details"),
                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )

                  ),
                ),
                height: 80,
                width: 350,
              ),

              SizedBox(
                height: 15,
              ),
              SizedBox(
                child: ElevatedButton(onPressed: () {
                },
                  child: ListTile(
                    leading: Icon(FontAwesomeIcons.bookBookmark),
                    title:Text("MTF"),
                    subtitle: Text("Margin Trading Facility"),

                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )

                  ),
                ),
                height: 80,
                width: 350,
              ),

              SizedBox(
                height: 15,
              ),
              SizedBox(
                child: ElevatedButton(onPressed: () {
                },
                  child: ListTile(
                    leading: Icon(FontAwesomeIcons.moneyBillTransfer),
                    title:Text("Transfer Stocks"),
                    subtitle: Text("Transfer Stocks to other Demat"),

                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )

                  ),
                ),
                height: 80,
                width: 350,
              ),
              SizedBox(
                height: 15,
              ),
              SizedBox(
                child: ElevatedButton(onPressed: () {
                },
                  child: ListTile(
                    leading: Icon(FontAwesomeIcons.indianRupee),
                    title:Text("Funds Settlement"),
                    subtitle: Text("Receiving unused Funds"),

                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )

                  ),
                ),
                height: 80,
                width: 350,
              ),
              SizedBox(
                height: 15,
              ),
              SizedBox(
                child: ElevatedButton(onPressed: () {
                },
                  child: ListTile(
                    leading: Icon(FontAwesomeIcons.bookBookmark),
                    title:Text("DDPI Status"),
                    subtitle: Text("Demat Debit and Pledge Instruction"),

                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )

                  ),
                ),
                height: 80,
                width: 350,
              ),
              SizedBox(
                height: 15,
              ),



              SizedBox(
                child: ElevatedButton(onPressed: () {
                  },
                  child: ListTile(
                    leading: Icon(FontAwesomeIcons.addressCard),
                    title:Text("Brokerage & Charge"),
                    subtitle: Text("View Charge"),

                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )

                  ),
                ),
                height: 80,
                width: 350,
              ),


              SizedBox(
                height: 10,
              ),

              SizedBox(
                child: ElevatedButton(onPressed: () {
                },
                  child: ListTile(
                    leading: Icon(Icons.delete),
                    title:Text("Closure Account"),
                    subtitle: Text("Close Trading & Demat Account"),

                  ),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5),
                          side: BorderSide(color: Colors.black26)
                      )
                  ),

                ),
                height: 80,
                width: 350,
              ),

              Divider(),
            ]

        ),
      ),
    );
  }
}


class Closedemat extends StatefulWidget {
  const Closedemat({super.key});

  @override
  State<Closedemat> createState() => _ClosedematState();
}

class _ClosedematState extends State<Closedemat> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Close Demat and Trading Account")),
          body: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                
              ],
            ),
          ),
    );
  }
}
