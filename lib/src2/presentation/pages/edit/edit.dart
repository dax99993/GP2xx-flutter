import 'package:flutter/material.dart';
import 'package:gp2xx/src2/presentation/pages/edit/edit_landscape.dart';
import 'package:gp2xx/src2/presentation/pages/edit/edit_portrait.dart';
import 'package:gp2xx/src2/data/models/types/effect_type.dart';
import 'package:gp2xx/src2/presentation/widgets/appbar/edit_appbar.dart';
import 'package:gp2xx/src2/presentation/widgets/box/box.dart';
import 'package:gp2xx/src2/presentation/widgets/box/parameter_box.dart';
import 'package:gp2xx/src2/presentation/widgets/chain/chain.dart';
import 'package:gp2xx/src2/presentation/widgets/chain/effect_chain.dart';
import 'package:gp2xx/src2/presentation/widgets/grid/effects_grid.dart';
import 'package:gp2xx/src2/presentation/widgets/images/effect_image.dart';
import 'package:gp2xx/src2/presentation/widgets/searchbar/searchbar.dart';
import 'package:gp2xx/src2/presentation/widgets/slider/slider.dart';
import 'package:gp2xx/src2/presentation/widgets/switch/switch.dart';

class EditPage extends StatelessWidget {
  const EditPage({super.key});

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
        if (orientation == Orientation.portrait) {
          return Scaffold(
            appBar: EditPageBar(),
            body: EditPagePortrait()
          );
        } else {
          return Scaffold(
            appBar: EditPageBar(),
            body: EditPageLandscape()
          );
        }
    });
  }
}