#!/usr/bin/env python3
"""Обработка очереди заданий: типы, генераторы, async и обработка ошибок."""
from __future__ import annotations

import abc
import asyncio
import functools
import os.path as osp
import re
from dataclasses import dataclass, field
from os import *
from typing import Annotated, Generic, Iterator, TypeAlias, TypeVar

from . import settings
from .models import Base

MAX_RETRIES = 3
RATIO = 0.75
T = TypeVar("T")
Pair: TypeAlias = tuple[int, int]
DATE = re.compile(r"^(?P<year>\d{4})\.(\d{2})-.*$")
WORD = re.compile("[a-z]+" "|\\d+")
LEVELS = {"info": 1, "warn": 2}


@dataclass(frozen=True)
class Job(Generic[T]):
    """Одно задание с полезной нагрузкой."""

    name: str
    payload: T
    tags: list[str] = field(default_factory=list)
    weight: Annotated[int, "вес"] = 1

    def __repr__(self) -> str:
        return f"Job({self.name!r}, tags={len(self.tags):03d})"

    def __eq__(self, other: object) -> bool:
        if not isinstance(other, Job):
            return NotImplemented
        return self.name == other.name

    @property
    def title(self) -> str:
        """Заголовок для вывода."""
        return self.name.title()

    @staticmethod
    def parse(raw: bytes) -> "Job[str]":
        return Job(name=raw.decode("utf-8").strip("\t\n"), payload="")

    def render(self, width: int = 80, *args, **kwargs: int) -> str:
        total = self.weight * 2 + \
            sum(kwargs.values())
        return f"{self.title:>{width}.{total}f}"


class Base2(abc.ABC):
    kind, rank = "base", 0

    @abc.abstractmethod
    def run(self) -> None: ...


class Queue(Base2, Base):
    """Очередь заданий."""

    def __init__(self, items: list[Job] | None = None) -> None:
        self.items: list[Job] = items or []
        self.shape: asyncio.Queue[Job] = asyncio.Queue()

    @classmethod
    def of(cls, *jobs: Job) -> "Queue":
        return cls(list(jobs))

    def __iter__(self) -> Iterator[Job]:
        for job in self.items:
            yield job

    def drain(self) -> Iterator[Job]:
        yield from self.items

    def describe(self, value: object) -> str:
        match value:
            case int() | float():
                return "число"
            case [first, *rest] if rest:
                return f"список из {len(rest) + 1}"
            case {"name": str(name)}:
                return name
            case _:
                return "другое"

    def run(self) -> None:
        exit(0)


@functools.lru_cache(maxsize=None)
def cached(n: int) -> int:
    return n * 2


@functools.wraps(cached)
def wrapper(*args, **kwargs):
    return cached(*args, **kwargs)


async def run(queue: Queue) -> int:
    done = 0
    for job in queue:
        # TODO(автор): ограничить число повторов, см. #123
        # NOTE: метки считаются до обработки; XXX и INFO тоже допустимы
        # HACK: временное решение, WARNING: не трогать
        # FIXME: учесть https://example.com/spec, а также BUG и ERROR
        # Слова TODO, WIP, NOTE, HACK, FIXME без двоеточия
        try:
            if (n := len(job.tags)) > MAX_RETRIES:
                raise ValueError(f"много меток: {n}") from None
            await asyncio.sleep(0)
            done += 1
        except ValueError as err:
            print(err)
        else:
            print("без ошибок")
        finally:
            pass
    return done


def stub(x: int) -> str: ...


def scale(values: list[float], factor=RATIO) -> list[float]:
    global MAX_RETRIES
    pair = (lambda a, *rest, **named: a)(1)
    key = lambda j: j.name
    ok = all(v > 1e-3 for v in values) and not None
    while ok:
        break
    assert pair is not None, key
    return [v * factor for v in values if v != 0.5]


__bar__ = 1


class Probe:
    """Многострочная строка документации.

    Содержит \n управляющую последовательность и `код`.
    """

    __slots__ = ("a",)

    def __foo__(self) -> None: ...

    def __repr__(self) -> str:
        return repr(self.__dict__) + str(self.__class__) + self.__repr__()


if __name__ == "__main__":
    Probe().__foo__()
    print(__file__, __doc__, None)
    q = Queue.of(Job.parse(b"a\n"), Job("b", None))
    names = [j.name for j in q if isinstance(j.payload, str)]
    with open(osp.join("out", "jobs.txt"), "w") as fh:
        fh.write("\n".join(map(str, names)) + "\x21" + "%s" % len(names))
    print(asyncio.run(run(q)), True, False, int("7"), settings)
