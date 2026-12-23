import type { User } from "./types";
import { readFile } from "node:fs/promises";

// Interfaces, type aliases and generics use the Lagoon type colour.
interface Greeting<T extends string> {
  readonly name: T;
  readonly count: number;
}

type Language = "en" | "zh" | "fr";

enum Mood {
  Calm = "calm",
  Bright = "bright",
}

class Lagoons {
  private readonly names: string[] = [];

  constructor(public readonly greeting: Greeting<string>) {}

  async greet(name: string, language: Language = "en"): Promise<string> {
    const validName = /^[\p{L}\s-]+$/u;
    if (!validName.test(name)) {
      throw new Error(`Invalid name: ${name}`);
    }

    const message = `${this.greeting.name}, ${name}!`;
    return language === "zh" ? `你好，${name}` : message;
  }
}

const lagoon = new Lagoons({ name: "Lagoon", count: 3 });
console.log(await lagoon.greet("Aurora"));
