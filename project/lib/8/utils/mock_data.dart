import '../models/option_model.dart';

List<OptionModel> getDialogOptions() {
  return [
    OptionModel(title: 'Option 1: Proceed', value: 'Option 1: Proceed'),
    OptionModel(title: 'Option 2: Settings', value: 'Option 2: Settings'),
    OptionModel(title: 'Option 3: Cancel', value: 'Option 3: Cancel'),
  ];
}
