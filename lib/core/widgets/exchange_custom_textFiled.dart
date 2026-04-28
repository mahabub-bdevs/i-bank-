import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:i_bank/core/core.dart';

class ExchangeCustomTextfiled extends StatefulWidget {
  final String? hintText;
  final String? usd;
  final TextEditingController? textController;
  const ExchangeCustomTextfiled({
    super.key,
    this.hintText,
    this.usd,
    this.textController,
  });

  @override
  State<ExchangeCustomTextfiled> createState() =>
      _ExchangeCustomTextfiledState();
}

class _ExchangeCustomTextfiledState extends State<ExchangeCustomTextfiled> {
  final List<Map<String, String>> currencies = [
    {"code": "VND", "name": "Viet Nam Dong"},
    {"code": "HK\$", "name": "Hong Kong Dollar"},
    {"code": "USD", "name": "Dollar"},
    {"code": "NT\$", "name": "Taiwan Dollar"},
    {"code": "J\$", "name": "Jamaika Dollar"},
  ];

  int selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.radius16)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: widget.textController,
              decoration: InputDecoration(
                hintText: widget.hintText ?? "Amount",
                border: InputBorder.none,
                hintStyle: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  color: AppColors.backgroundDark.withValues(alpha: 0.4),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
          ),
          Container(
            height: 30,
            width: 1,
            color: Colors.grey.shade300,
            margin: const EdgeInsets.symmetric(horizontal: 10),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                currencies[selectedIndex]['code']!,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  color: AppColors.backgroundDark.withValues(alpha: 0.6),
                  fontSize: getSp(AppDimensions.font16),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () {
                  _showCurrencyDialog(context);
                },
                child: Icon(
                  Icons.unfold_more,
                  color: Colors.grey.shade600,
                  size: 24,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showCurrencyDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              titlePadding: EdgeInsets.zero,
              title: Padding(
                padding: const EdgeInsets.only(top: 20, right: 15, left: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 24),
                    const Text(
                      "Select the currency",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.close,
                        color: Colors.grey,
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: currencies.length,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedIndex == index;
                    var item = currencies[index];

                    return InkWell(
                      onTap: () {
                        setDialogState(() {
                          selectedIndex = index;
                        });
                        setState(() {});
                        Navigator.pop(context);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                "${item['code']} ( ${item['name']} )",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: isSelected
                                      ? Colors.indigo
                                      : Colors.grey,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check,
                                color: Colors.indigo,
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}
