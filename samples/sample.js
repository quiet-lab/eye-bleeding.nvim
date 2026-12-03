#!/usr/bin/env node
"use strict";
import React, { useState } from "react";
import * as utils from "./utils.js";
export * from "./constants.js";
export * as shared from "./shared.js";

/**
 * Задача списка.
 * @typedef {Object} Task
 * @property {string} title - заголовок
 * @prop {number} [id=0] - номер
 */

/**
 * Обработчик обхода.
 * @callback Visitor
 * @param {Task} task - обходимая задача
 * @returns {boolean} продолжать ли обход
 */

/**
 * Хранилище задач с приватным состоянием.
 * @class
 * @param {string} title - заголовок списка
 * @param {Object.<string, number>} options - настройки
 * @param {Array<Task>|null} [tasks] - начальные задачи
 * @returns {Store} новое хранилище
 * @alias module:store/items~Store#add
 * @extends Base.Store
 */
@sealed
export class Store {
  #items = [];
  static #count = 0;
  static LIMIT = 10n;

  constructor(title, { sorted = false, ...rest } = {}) {
    this.title = title;
    this.sorted = sorted;
    this.options = rest;
    Store.#count += 1;
  }

  get size() {
    return this.#items.length;
  }

  @bound
  @ns.pinned
  @throttle(100)
  @ns.logged("add")
  add(...tasks) {
    this.#items.push(...tasks);
    return this;
  }

  static get created() { return Store.#count; }
}

// TODO(автор): вынести пределы в настройки, см. #123
// NOTE: хранилище не потокобезопасно; XXX и INFO тоже допустимы
// HACK: временное решение, WARNING: не трогать
// FIXME: учесть https://example.com/spec, а также BUG и ERROR
// Слова TODO, WIP, NOTE, HACK, FIXME без двоеточия
/**
 * Тег шаблона.
 * @function tag
 * @method tag
 * @func tag
 */
function tag(strings, ...values) {
  return strings.raw.join("|") + values.length;
}

const DATE = /^(?<year>\d{4})-(\d{2})-(\d{2})\.\w+.[a-f]$/gu;
const NAMES = new Set(["a", "b"]);

function* range(from, to, step = 1) {
  for (let i = from; i < to; i += step) yield i;
}

async function readAll(streams) {
  const out = [];
  for await (const chunk of streams) {
    out.push(chunk?.text ?? "");
  }
  return out;
}

function describe(value) {
  switch (typeof value) {
    case "number":
      return value > 0 ? "положительное" : "не положительное";
    case "string":
      return `строка «${value}»\t`;
    default:
      return value instanceof Store ? "хранилище" : tag`другое ${value}`;
  }
}

const render = ({ title, size = 0 }, [first], { id: ident }, last) => title + size + first + ident;
const square = n => n * n;
const withDefault = ({ scale } = { scale: 2 }) => scale;
const cube = (n) => n ** 3 / 2;
const cached = function memo(n) { return n; };
const handlers = {
  click: () => 1,
  press: function () { return 2; },
  async load() { return 3; },
};
let slot = {};
slot.run = () => 4;
slot.run = function () { return 5; };
let direct = () => 6;
direct = () => 7;
direct = function () { return 8; };
const gen = function* inner() { yield 1; };

function summarize(store, items) {
  const MAX = 10;
  const { title, size } = store;
  const [head, ...tail] = items;
  const box = { title, head, MAX };
  const flags = [!store, ~size, -size, +size, delete box.title, void 0, typeof tail];
  outer: for (const item of items) {
    do {
      if (item > 3) continue outer;
    } while (false);
    while (item < 0) break outer;
  }
  try {
    if (head === undefined || head === null) throw new TypeError("пусто");
  } catch (err) {
    console.error(err, arguments.length, window.name, document.title);
  } finally {
    module.exports = {};
  }
  const kinds = [Object, Function, Boolean, Symbol, Number, Math, Date, String, RegExp, Map, Set, Promise, Array, Intl];
  const base = parseInt("12") + parseFloat("1.5") + NaN + Infinity + eval("1");
  return [flags, kinds, base, self.name, require("fs"), new Store("список"), DATE, NAMES];
}

function Item({ task, done }) {
  return <li className={done ? "done" : ""}>{task.title}</li>;
}

export default function App({ store }) {
  const [filter, setFilter] = useState("");
  const items = [...range(0, store.size)].map((i) => ({ id: i, title: `#${i}` }));
  return (
    <>
      <title>Задачи</title>
      <h1>Список</h1>
      <h2>Раздел</h2>
      <h3>Подраздел</h3>
      <h4>Группа</h4>
      <h5>Пункт</h5>
      <h6>Деталь</h6>
      <p>
        <strong>важно</strong> <em>курсив</em> <s>старое</s> <u>подчёркнуто</u> <code>код</code>
        <a href="https://example.com/docs">документация</a>&nbsp;&copy;
      </p>
      <img src="/logo.png" alt="логотип" />
      <input value={filter} onChange={(e) => setFilter(e.target.value)} />
      <ul>{items.map((t) => <Item key={t.id} task={t} done={false} />)}</ul>
      <Provider value={store}>
        <Item task={items[0]} done />
      </Provider>
      <Layout.Panel>
        <Layout.Divider />
      </Layout.Panel>
    </>
  );
}
