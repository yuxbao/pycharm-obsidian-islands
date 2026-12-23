/** A tiny JavaScript preview of the Lagoon palette. */
const greet = (name = "world") => {
  const capitalized = /^[A-Z]\w+/u;
  return `Hello, ${capitalized.test(name) ? name : "friend"}!`;
};

class Lagoon {
  color = "#88C0D0";
  depth = 3;

  describe() {
    return `${this.color} · ${this.depth}`;
  }
}

const lake = new Lagoon();
console.log(greet("Aurora"), lake.describe());
