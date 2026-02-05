validinput(String val, int min, int max) {
  if (val.isEmpty) {
    return "cann't be empty";
  }
  if (val.length < min) {
    return "cann't be less than $min";
  }
  if (val.length > max) {
    return "can't be larger than $max";
  }
}
