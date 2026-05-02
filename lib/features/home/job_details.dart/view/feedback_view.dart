import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:upply_app/features/home/job_details.dart/data/feedback_model.dart';
import 'package:upply_app/features/profile/creater_profile/widget/custom_appbar.dart';
import 'package:upply_app/shared/custom_text.dart';

class FeedbackView extends StatefulWidget {
  final FeedbackModel d;

  const FeedbackView({super.key, required this.d});

  @override
  State<FeedbackView> createState() => _FeedbackViewState();
}

class _FeedbackViewState extends State<FeedbackView> {

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    Color getScoreColor(int value) {
      if (value >= 70) return Colors.green;
      if (value >= 40) return Colors.orange;
      return Colors.red;
    }

    return Scaffold(
      backgroundColor: const Color(0xffF7F7FB),
      appBar: CustomAppbar(
        text: 'Analysis',
        onTap: () {
          Navigator.pop(context);
        },
      ),
      body: isLoading
    ? Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Lottie.asset(
        'assets/animations/Loading animation blue.json',
        width: 120,
      ),
      SizedBox(height: 10),
      Text("Analyzing your resume..."),
    ],
  ),
)
    : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        
        
        child: Column(
          children: [
           
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                 
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 140,
                        height: 140,
                        child: CircularProgressIndicator(
                          value: widget.d.jobMatchScore / 100,
                          strokeWidth: 10,
                          backgroundColor: Colors.grey.shade200,
                          valueColor: AlwaysStoppedAnimation(
                            getScoreColor(widget.d.jobMatchScore),
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            "${widget.d.jobMatchScore}%",
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text("Match Score"),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                 
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "KEY STRENGTHS",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(color: Colors.white),
                          child: Wrap(
                            spacing: 5,
                            runSpacing: 10,

                            children: widget.d.topStrengths.map((e) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xffE8F5E9),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  e,
                                  style: const TextStyle(color: Colors.green),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  
                  buildBar("EXPERIENCE LEVEL", widget.d.score['EXPERIENCE_LEVEL']),
                  buildBar("SKILLS ALIGNMENT", widget.d.score['SKILLS_ALIGNMENT']),
                  buildBar("RELEVANCE", widget.d.score['RELEVANCE']),
                  buildBar("CULTURE FIT", widget.d.score['CULTURE_FIT']),
                  buildBar("IMPACT", widget.d.score['IMPACT']),
                ],
              ),
            ),
            const SizedBox(height: 20),
            buildAdviceCard(),
            const SizedBox(height: 20),
            buildAnalysisDetails(),
            const SizedBox(height: 20),

            
            buildSkillCard(
              title: "MATCHED SKILLS",
              list: widget.d.matchedSkills,
              color: Colors.green,
              bg: const Color(0xffE8F5E9),
            ),

            const SizedBox(height: 20),

            
            buildSkillCard(
              title: "MISSING SKILLS",
              list: widget.d.missingSkills,
              color: Colors.red,
              bg: const Color(0xffFDECEC),
            ),

            const SizedBox(height: 20),

            
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "QUICK WINS",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),

                  ...List.generate(widget.d.quickWins.length, (i) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xffF4F4F8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 12,
                            backgroundColor: const Color(0xff6C63FF),
                            child: Text(
                              "${i + 1}",
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(widget.d.quickWins[i])),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
            // Container(
            //   width: double.infinity,
            //   decoration: BoxDecoration(
            //     color: Colors.white,
            //     borderRadius: BorderRadius.circular(12),

            //   ),child: Column(
            //     mainAxisAlignment: MainAxisAlignment.start,
            //     children: [
            //       Container(
            //         width: double.infinity,
            //         decoration: BoxDecoration(
            //           color: Colors.blue.shade50,
            //           borderRadius: BorderRadius.only(
            //             topLeft: Radius.circular(12),
            //             topRight: Radius.circular(12)
            //           )
            //         ),child: Padding(
            //           padding: const EdgeInsets.all(8),
            //           child: Column(
            //             crossAxisAlignment: CrossAxisAlignment.start,
            //             children: [
            //               CustomText(text: 'Apply with this Analysis', color: Colors.blue, weight: FontWeight.bold, size: 18),
            //               CustomText(text: 'Direct Contact / External Application', color: Colors.blue, weight: FontWeight.w300, size: 16),
            //             ],
            //           ),
            //         ),
            //       )
            //     ],
            //   ),
            // )
          ],
        ),
      ),
    );
  }

 
  Widget buildBar(String title, int value) {
    final color = value >= 70
        ? Colors.green
        : value >= 40
        ? Colors.orange
        : Colors.red;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title),
            Text(
              "$value%",
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: TweenAnimationBuilder(
            tween: Tween<double>(begin: 0, end: value / 100),
            duration: const Duration(milliseconds: 800),
            builder: (context, val, _) {
              return LinearProgressIndicator(
                value: val,
                minHeight: 8,
                color: color,
                backgroundColor: Colors.grey.shade200,
              );
            },
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

 
  Widget buildSkillCard({
    required String title,
    required List list,
    required Color color,
    required Color bg,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Align(
          //   alignment: Alignment.centerLeft,
          //   child: Text(
          //     title,
          //     style: TextStyle(color: color, fontWeight: FontWeight.bold),
          //   ),
          // ),
          // const SizedBox(height: 10),
          // Wrap(
          //   spacing: 8,
          //   runSpacing: 8,
          //   children: list.map((e) {
          //     return Container(
          //       padding:
          //           const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          //       decoration: BoxDecoration(
          //         color: bg,
          //         borderRadius: BorderRadius.circular(20),
          //       ),
          //       child: Text(
          //         e,
          //         style: TextStyle(color: color),
          //       ),
          //     );
          //   }).toList(),
          // )
          Container(
            height: 40,
            width: double.infinity,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CustomText(
                      text: title,
                      color: color,
                      weight: FontWeight.bold,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: list.map((e) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(e, style: TextStyle(color: color)),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildAnalysisDetails() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "ANALYSIS DETAILS",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 10),

          buildTile("EXPERIENCE_LEVEL"),
          buildTile("SKILLS_ALIGNMENT"),
          buildTile("RELEVANCE"),
          buildTile("CULTURE_FIT"),
          buildTile("IMPACT"),
        ],
      ),
    );
  }

  Widget buildTile(String key) {
    final value = widget.d.score[key] ?? 0;
    final desc = widget.d.feedback[key] ?? '';
    final fix = widget.d.fixes[key] ?? '';

    Color color = value >= 70
        ? Colors.green
        : value >= 40
        ? Colors.orange
        : Colors.red;

    return ExpansionTile(
      initiallyExpanded:
    key == "EXPERIENCE_LEVEL" || key == "SKILLS_ALIGNMENT",
      tilePadding: EdgeInsets.zero,

      title: Row(
        children: [
          Icon(Icons.circle, size: 10, color: color),
          const SizedBox(width: 8),
          Text(key.replaceAll("_", " ")),
          const Divider(height: 10),
        ],
      ),

      trailing: Text(
        "$value%",
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
      iconColor: Colors.grey,
      collapsedIconColor: Colors.grey,

      children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: Text(desc, style: TextStyle(color: Colors.grey.shade600)),
        ),

        if (fix.isNotEmpty)
          Container(
            margin: const EdgeInsets.all(10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "HOW TO IMPROVE",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(fix, style: TextStyle(color: Colors.grey.shade600)),
              ],
            ),
          ),
      ],
    );
  }

  Widget buildAdviceCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.track_changes, color: Colors.blue),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "STRATEGIC ADVICE",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 5),
                Text(widget.d.summary), 
              ],
            ),
          ),
        ],
      ),
    );
  }
}
