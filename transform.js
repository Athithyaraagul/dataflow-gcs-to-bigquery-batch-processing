function transform(line) {
  if (line.startsWith("age,")) {
    return null;  // drop header
  }

  var parts = line.split(",");
  return JSON.stringify({
    age: parseInt(parts[0]),
    gender: parseInt(parts[1]),
    miles: parseInt(parts[2]),
    debt: parseInt(parts[3]),
    income: parseInt(parts[4]),
    sales: parseInt(parts[5])
  });
}

