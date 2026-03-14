import 'package:depi_task_5/screens/widgets/book_button.dart';
import 'package:depi_task_5/screens/widgets/header_widget.dart';
import 'package:depi_task_5/screens/widgets/hero_image.dart';
import 'package:depi_task_5/screens/widgets/hotel_card.dart';
import 'package:depi_task_5/screens/widgets/offer_card.dart';
import 'package:depi_task_5/screens/widgets/price_section.dart';
import 'package:depi_task_5/screens/widgets/review_list.dart';
import 'package:depi_task_5/screens/widgets/tab_switcher.dart';
import 'package:flutter/material.dart';


class SmartHotelBookingPage extends StatefulWidget {
  const SmartHotelBookingPage({super.key});

  @override
  State<SmartHotelBookingPage> createState() => _SmartHotelBookingPageState();
}

class _SmartHotelBookingPageState extends State<SmartHotelBookingPage> {
  bool showReviews = false;
  double price = 1;
  final TextEditingController controller = TextEditingController(text: "1");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff0f2f5),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            const HeaderWidget(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [

                    const SizedBox(height: 20),

                    const HeroImage(),

                    const SizedBox(height: 15),

                    if (showReviews) const HotelCard(),

                    const SizedBox(height: 15),

                    TabSwitcher(
                      showReviews: showReviews,
                      onOffers: () {
                        setState(() => showReviews = false);
                      },
                      onReviews: () {
                        setState(() => showReviews = true);
                      },
                    ),

                    const SizedBox(height: 20),

                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      child: showReviews
                          ? const ReviewList()
                          : const OfferCard(),
                    ),

                    const SizedBox(height: 25),

                    PriceSection(
                      price: price,
                      controller: controller,
                      onChanged: (value) {
                        setState(() {
                          price = value;
                          controller.text = value.toInt().toString();
                        });
                      },
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),

             BookingButton(onPressed: (){},)
          ],
        ),
      ),
    );
  }
}
