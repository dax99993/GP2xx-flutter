
abstract class DeviceRepository {



  /*
  Here we define the contract for all the available actions
  */
  // General Commands
  void changePreset(int presetNumber); // Change to preset in presetNumber slot
  // void nextPreset(int presetNumber); // Change to next preset (cycling)
  // void prevPreset(int presetNumber); // Change to previous preset
  // void nextBank(int presetNumber);
  // void prevBank(int presetNumber);
  // void loadPreset(int presetNumber, Preset preset);
  // void loadIR(int irNumber, IR ir);
  // void loadNam(int namNumber, Nam nam);


  // Preset Commands
  // void changeEffectUnitsOrder(List<int> order); // Change the order of effectUnits
  // void changeEffectUnit(int chainId, int effectId); // Change effect unit implementation for particular type of effect 
  // void toggleEffectUnit(int chainId); // Toggle state of Effect unit ; on or off

  // Preset Settings Commands
  // void setPresetBpm(int bpm);
  // void setPresetPan(int pan);
  // void setPresetVol(int vol);
  // void setPresetKnobSettings(int id, KnobSettings knobSettings);
  // void setPresetExpSettings();
  // void setPresetCtrlSettings();
  // void setPresetFxLoopSettings();

  // Effect Commands
  //void setParameterValue(int parameterId, double parameterValue);
  // 

}