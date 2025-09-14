import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

class FundPage extends StatefulWidget{
  @override
  State<FundPage> createState() => _FundPageState();
}

class _FundPageState extends State<FundPage>{
  final double amountUtilized = 37.22;
  final double maxAmount = 50.00;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Trading Balance'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Trading Balance',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              '₹0.00',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Last updated at 07:04 am on 29 Dec 2024',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>WithdrawPage(16.0)));
                  },
                  child: Text('WITHDRAW'),
                  style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5)
                      )
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> Viewallpayment()));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue,shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5))),
                  child: Text('ADD FUNDS',style: TextStyle(color: Colors.white),),
                ),
              ],
            ),
            SizedBox(height: 16),
            Wrap(
              spacing: 8.0,
              children: [
                Chip(label:
                ListTile(
                  leading: CircleAvatar(
                    child: Icon(Icons.person),
                  ),
                  title: Text('Parsaniya Akash Mukeshbhai'),
                  subtitle: Text('Client ID: P52534020'),
                ),
                )
              ],

            ),
            SizedBox(height: 10),
            Center(child:
            Text(
              'Amount Utilised Today',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),),
            SizedBox(height: 25),
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 150,
                    width: 150,
                    child: PieChart(
                      PieChartData(
                        startDegreeOffset: 180, // Semi-circle effect
                        sections: [
                          PieChartSectionData(
                            value: amountUtilized,
                            color: Colors.red,
                            showTitle: false,
                            radius: 40,
                          ),
                          PieChartSectionData(
                            value: maxAmount - amountUtilized,
                            color: Colors.green,
                            showTitle: false,
                            radius: 40,
                          ),
                        ],
                        sectionsSpace: 2,
                        centerSpaceRadius: 50, // Inner space for amount text
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Icon(Icons.account_balance_wallet, size: 30, color: Colors.red),
                      Text(
                        '₹$amountUtilized',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'AMOUNT UTILISED',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),),

            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('₹$amountUtilized'),
                Text('₹$maxAmount'),
              ],
            ),
          ],
        ),
      ),

    );
  }

}


class Viewallpayment extends StatefulWidget {
  const Viewallpayment({super.key});

  @override
  State<Viewallpayment> createState() => _ViewallpaymentState();
}

class _ViewallpaymentState extends State<Viewallpayment> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Funds"),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          PayBox(),
          SizedBox(height: 12),
          PayReg(),
          SizedBox(height: 12),
          FundTrang()
        ],

      ),
    );
  }
}
class PayBox extends StatefulWidget {

  @override
  State<PayBox> createState() => _PayBoxState();
}

class _PayBoxState extends State<PayBox> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Trading Balance ₹ 0.00',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),

          Divider(),
          SizedBox(height: 10),
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              prefixText: '₹ ',
              labelText: 'Enter Amount',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 10),

        ],
      ),
    );
  }
}

class PayReg extends StatefulWidget {
  const PayReg({super.key});

  @override
  State<PayReg> createState() => _PayRegState();
}

class _PayRegState extends State<PayReg> {
  String? _selectedOption = 'SBI';
  String? _unselectedOption = 'HDFC';
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pay Using Registered Bank Account',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [

                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'KOTAK MAHINDRA BANK',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        '•••• 8536',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              TextButton(
                onPressed: () {


                },
                child: Text(
                  'CHANGE',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(
            'Select Payment Method',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 10),
          PaymentMethodButton(
            avatar: CircleAvatar(
              child: Image.asset("assets/images/Gpay.jpg"), // Add your image URL
              radius: 20,
            ),
            title: 'Google Pay',

          ),

          SizedBox(height: 10),
          PaymentMethodButton(
            avatar: CircleAvatar(
              child: Image.asset("assets/images/Gpay.jpg"), // Add your image URL
              radius: 20,
            ),
            title: 'UPI',

          ),

          SizedBox(height: 10),
          PaymentMethodButton(
            avatar: CircleAvatar(
              backgroundImage: NetworkImage(''), // Add your image URL
              radius: 20,
            ),
            title: 'Net Banking',
          ),

        ],
      ),
    );
  }
}

class PaymentMethodButton extends StatelessWidget {
  final CircleAvatar avatar;
  final String title;
  final String? subtitle;

  PaymentMethodButton({
    required this.avatar,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(16.0),
        backgroundColor: Colors.grey[200],
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
      child: Row(
        children: [
          avatar, // Add the CircleAvatar widget here
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
            ],
          ),
          Spacer(),
          Icon(
            Icons.arrow_forward_ios,
            color: Colors.black54,
          ),
        ],
      ),
    );
  }
}


class FundTrang extends StatefulWidget {


  @override
  State<FundTrang> createState() => _FundTrangState();
}

class _FundTrangState extends State<FundTrang> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: ListTile(
        leading: Icon(FontAwesomeIcons.history),
        title: Text("Fund Transactions"),
        subtitle: Text("Add Funds and Withdraw history"),
        trailing: Icon(Icons.arrow_forward_ios),
      ),
    );
  }
}


class WithdrawPage extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();
  final double balance;

  WithdrawPage(this.balance);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Withdraw Fund'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          PayBox(),
          SizedBox(height: 12),
          SelectBottomSheet()



        ],

      ),
    );
  }
}
class PayBox1 extends StatefulWidget {

  @override
  State<PayBox1> createState() => _PayBox1State();
}

class _PayBox1State extends State<PayBox1> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.0),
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'Withdraw Balance ₹ 0.00',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),

          Divider(),
          SizedBox(height: 10),
          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              prefixText: '₹ ',
              labelText: 'Enter Amount',
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 10),

        ],
      ),
    );
  }
}

class SelectBottomSheet extends StatefulWidget {
  @override
  _SelectBottomSheetState createState() => _SelectBottomSheetState();
}

class _SelectBottomSheetState extends State<SelectBottomSheet> {
  String _selectedOption = 'No Selection';
  bool _canProceed = false;

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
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
          height: 250,
          child: Column(
            children: <Widget>[
              ListTile(
                title: Text('Option 1'),
                onTap: () {
                  _selectOption('Option 1');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Option 2'),
                onTap: () {
                  _selectOption('Option 2');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: Text('Option 3'),
                onTap: () {
                  _selectOption('Option 3');
                  Navigator.pop(context);
                },
              ),
              TextButton(
                onPressed: _canProceed ? _proceed : null,
                child: Text('Proceed'),
              ),
              Text('Selected: $_selectedOption'),
            ],
          ),

        );

      },

    );
  }

  void _selectOption(String option) {
    setState(() {
      _selectedOption = option;
      _canProceed = true;
    });
  }

  void _proceed() {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('Proceeding with $_selectedOption'),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          TextButton(
            onPressed: () => _showBottomSheet(context),
            child: Text('Select Option'),
          ),
          SizedBox(height: 20),

          SizedBox(height: 20),

        ],
      ),
    );

  }
}






