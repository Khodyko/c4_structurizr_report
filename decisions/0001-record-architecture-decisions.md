# 1. Record architecture decisions

Date: 2026-12-27

## Status

Accepted

## Context

Нужно хранить значимые архитектурные решения рядом с моделью C4, а не только в wiki-картинках.

## Decision

Используем формат ADR (adr-tools) в каталоге `decisions/` и подключаем через `!adrs` в `workspace.dsl`.

## Consequences

- Решения видны в Structurizr в разделе **Decisions** и в git diff.
- Текст ADR можно менять без правки диаграмм.