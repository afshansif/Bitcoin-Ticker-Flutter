import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'dart:io';

import 'coin_data.dart';

class PriceScreen extends StatefulWidget {
  @override
  _PriceScreenState createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  CoinData coinData = CoinData();
  String selectedCurrency = 'AUD';
 // double? data;
  String? bitCoin;

  int? btc;
  int? eth;
  int? ltc;

  Widget getAndriodDropDownMenu() {
    List<DropdownMenuItem> listDropDownMenuItems = [];

    for (String currency in currenciesList) {
      var listOfMenu = DropdownMenuItem(
        child: Text(currency),
        value: currency,
      );
      listDropDownMenuItems.add(listOfMenu);
    }
    return DropdownButton(
      value: selectedCurrency,
      items: listDropDownMenuItems,
      onChanged: (value) {
        setState(() {
          selectedCurrency = value;
        });
      },
    );
  }

  Widget getIOSPiker() {
    List<Text> piker = [];

    for (String currency in currenciesList) {
      var textwidget = Text(currency);
      piker.add(textwidget);
    }

    return CupertinoPicker(
      backgroundColor: Colors.lightBlue,
      itemExtent: 30.0,
      onSelectedItemChanged: (selectedIndex) {
        setState(() {
          selectedCurrency = currenciesList[selectedIndex];
        });
      },
      children: piker,
    );
  }

  Future<int> getCoinData(int i) async {

    String coin = cryptoList[i];
    double data = await coinData.getCoinData(selectedCurrency, coin);
    // print('$selectedCurrency ${data.toStringAsFixed(1)}');
    // print(data.toInt());
    int indata = await data.toInt();
    //print(indata);
    return indata;
  }

  void getResult () async {
    btc =  await getCoinData(0);
    eth = await getCoinData(1);
    ltc = await getCoinData(2);
    print('btc = $btc');
    print('eth = $eth');
    print('ltc = $ltc');
  }

  @override
  void setState(VoidCallback fn) {
    super.setState(fn);

    getResult();
  }

  @override
  Widget build(BuildContext context) {
    //getResult();
    return Scaffold(
      appBar: AppBar(
        title: Text('🤑 Coin Ticker'),
        backgroundColor: Colors.lightBlue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        // mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(18.0, 18.0, 18.0, 0),
                child: Card(
                  color: Colors.lightBlueAccent,
                  elevation: 5.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 15.0, horizontal: 28.0),
                    child: Text(
                      '1 BTC = $btc $selectedCurrency',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20.0,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(18.0, 18.0, 18.0, 0),
                child: Card(
                  color: Colors.lightBlueAccent,
                  elevation: 5.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 15.0, horizontal: 28.0),
                    child: Text(
                      '1 ETH = $eth $selectedCurrency',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20.0,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(18.0, 18.0, 18.0, 0),
                child: Card(
                  color: Colors.lightBlueAccent,
                  elevation: 5.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(vertical: 15.0, horizontal: 28.0),
                    child: Text(
                      '1 LTC = $ltc $selectedCurrency',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20.0,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
                //  margin: EdgeInsets,
                height: 150.0,
                alignment: Alignment.center,
                padding: EdgeInsets.only(bottom: 30.0),
                color: Colors.lightBlue,
                child:
                    Platform.isIOS ? getIOSPiker() : getAndriodDropDownMenu()),
          ),
        ],
      ),
    );
  }
}
