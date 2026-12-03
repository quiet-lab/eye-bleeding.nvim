#!/usr/bin/env ts-node
"use strict";
import type { Request } from "./http";
import { EventEmitter } from "node:events";
import * as path from "node:path";
import fs = require("node:fs");

export * from "./models";
export * as helpers from "./helpers";
export { path as nodePath };

/**
 * Состояние учётной записи.
 * @typedef {Object} Account
 * @property {string} name - имя
 * @param {number} id - номер
 * @returns {Status} состояние
 * @alias module:accounts/status~Status#active
 */

/**
 * Обработчик смены состояния.
 * @callback Listener
 * @function notify
 * @param {Status} next - новое состояние
 */
export enum Status {
  Active = "active",
  Closed = "closed",
}

export interface User {
  readonly id: number;
  name: string;
  email?: string;
  roles: Array<"admin" | "guest">;
  onChange: () => void;
  describe?(prefix: string): string;
  [key: string]: unknown;
}

declare global {
  interface Window {
    appVersion: string;
  }
}
declare function legacy(value: number): void;

type Admin = User & { level: number };
type Result<T> = { ok: true; value: T } | { ok: false; error: Error };
type Keys = keyof User;
type Nullable<T> = { [K in keyof T]: T[K] | null };
type Mutable<T> = { -readonly [K in keyof T]-?: T[K] };
type Frozen<T> = { +readonly [K in keyof T]+?: T[K] };
type Partial2<T> = { [K in keyof T]?: T[K] };
type Getters<T> = { [K in keyof T as `get${string & K}`]: () => T[K] };
type Label<A extends string, B extends string> = `${A}-${B}`;
type ElementOf<T> = T extends Array<infer U> ? U : never;
type Point = [x: number, y?: number];
type MaybeNumber = [number?];

const DEFAULTS = { retries: 3, host: "localhost" } as const;
const CONFIG = { port: 8080 } satisfies Record<string, number>;
type Config = typeof CONFIG;

function log(target: unknown, key: string): void { console.log(`call\t${key}\n`); }
const marker = (label: string) => (target: unknown): void => { console.log(label); };

export abstract class Repository<T extends { id: number }> extends EventEmitter {
  private items = new Map<number, T>();
  protected readonly name: string;
  public static count = 0;
  #secret = 42;
  public note?: string;
  public cache!: Map<number, T>;

  constructor(name: string, ...rest: number[]) {
    super();
    this.name = name;
  }

  abstract validate(item: T): boolean;
  abstract describe?(item: T): string;

  @log
  @Reflect.metadata("role", "add")
  @ns.audit
  @ns.track("add")
  @marker("add")
  public add(item: T, force?: boolean): void {
    if (!this.validate(item)) throw new Error(`bad item ${item.id}`);
    this.items.set(item.id, item);
    Repository.count++;
  }

  public find(id: number): T | undefined {
    return this.items.get(id) ?? undefined;
  }

  public secret(): number { return this.#secret; }
  public hint?(): string { return "подсказка"; }
}

export function isAdmin(user: User | Admin): user is Admin {
  return "level" in user;
}

const EMAIL = /^(?<user>[\w.]+)@[\w.]+\.[a-z]{2,}.$/i;

export async function load<T>(url: string): Promise<Result<T>> {
  try {
    const res = await fetch(url);
    const data = (await res.json()) as T;
    const text = await fs.promises.readFile(url);
    return { ok: true, value: data };
  } catch (err) {
    return { ok: false, error: err as Error };
  } finally {
    console.log("done");
  }
}

export const label = (u: User): string =>
  `${u.name} <${u.email?.toLowerCase() ?? "нет"}>${EMAIL.test(u.email ?? "") ? "" : "!"}`;

const first = (xs: Point): number => xs[0];
const double = n => n * 2;
const compute = function named(a: number, { b, c = 2 }: { b: number; c?: number }, [d]: number[], { e: renamed }: { e: number }): number {
  return a / b + c + d;
};

// TODO(автор): вынести пределы в настройки, см. #123
// NOTE: счётчик не потокобезопасен; XXX и INFO тоже допустимы
// HACK: временное решение, WARNING: не трогать
// FIXME: учесть https://example.com/spec, а также BUG и ERROR
// Слова TODO, WIP, NOTE, HACK, FIXME без двоеточия
function* counter(limit: number) {
  for (let i = 0; i < limit; i++) yield i;
}
const gen = function* inner() { yield 1; };

export default function entry(): void {}
let current: User | null = null;
export const nothing: undefined = void 0;
const handlers = {
  click: () => 1,
  press: function () { return 2; },
  async fetch() { return 3; },
};
let slot: { run?: () => void } = {};
slot.run = () => 4;
slot.run = function () { return 5; };
let direct = () => 6;
direct = () => 7;
direct = function () { return 8; };

function main(user: User, items: number[]): string {
  const { name, email = "нет" } = user;
  const [head, ...tail] = items;
  const MAX = 10;
  const box = { name, head, MAX };
  const out = !user.email ? -1 : +tail.length;
  const missing = delete box.name;
  outer: for (const item of items) {
    do {
      if (item > 3) continue outer;
    } while (false);
    while (item < 0) break outer;
  }
  switch (typeof head) {
    case "number":
      return `${out}`;
    default:
      throw new TypeError("не число");
  }
  return String(missing) + eval("1") + parseInt("2") + NaN + Infinity + Intl.name + self.name + legacy(1)!;
}

const result = await (await fetch("/api")).json();
const value = (await fetch("/api")).headers.get("x");
console.log(result, value, main, direct, current, handlers, gen, compute, first, double, label, counter);
