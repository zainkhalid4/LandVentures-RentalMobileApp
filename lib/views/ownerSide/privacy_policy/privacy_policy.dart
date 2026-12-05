import 'package:flutter/material.dart';
import 'package:landabout/constants/colors.dart';
import 'package:landabout/widgets/custom_new_header.dart';

class OwnerPrivacyPolicy extends StatelessWidget {
  const OwnerPrivacyPolicy({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.lightGrey,
      body: Column(
        children: [
          CustomNewHeader(
            text: 'Privacy Policy',
            isBackArrow: true,
          ),
          SizedBox(
            height: 30,
          ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child: Text(
                  "The following capitalized terms shall have the following meaning, except where the context otherwise requires:\n\n"
                  "Advertising Agreement\n"
                  "– an agreement for the provision of advertising services or products entered into between the Company and the Client.\n\n"
                  "Ad Services Package\n"
                  "– the bundle of advertising product or service which the Company agrees to provide to the Customer, as set out in the relevant order form provided by the Company and signed by the Client to order the Ad Services Package pursuant to these Terms and the terms of the Advertising Agreement.\n\n"
                  "User\n"
                  "- the User entity that is party to the Advertising Agreement.\n\n"
                  "Affiliates\n"
                  "– any company that is controlled or owned by Land Ventures, any company commonly controlled or owned by Land Ventures and any Dubizzle Group entity jointly offering the Service.\n\n"
                  "Intellectual Property Rights\n"
                  "- all intellectual property, including patents, trade marks, rights in goodwill, database rights and rights in data, rights in designs, copyrights and topography rights (whether or not any of these rights are registered, and including applications and the right to apply for registration of any such rights) and all inventions, rights in know-how, trade secrets and confidential information, customer and supplier lists and other proprietary knowledge and information and all rights under licences and consents in relation to any such rights and all rights and forms of protection of a similar nature or having equivalent or similar effect to any of these which may subsist anywhere in the world for their full term, including any renewals and extensions.",
                  style: TextStyle(
                    fontFamily: 'SF Pro Text',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
