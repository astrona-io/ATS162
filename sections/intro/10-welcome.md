# Welcome To The Course

Welcome, and thank you for joining. This course answers three questions that come up as soon as you work with real configuration files: how do you know a file is written well, how do you find one value in a long file, and how do you know the data in a file is what the program expects? You will run every command yourself on a practice machine, and you will see the real output of each one.

This page tells you who the course is for, what you will be able to do, and how the course works. Read it once before you start. It takes about five minutes.

## Who this course is for

This course is for people who can already read and write simple YAML and JSON: mappings, lists, strings, numbers and booleans. The first two courses of the YAML & Config Fundamentals track teach exactly that. You do not need to be a programmer. You need to know how to open a terminal, move between folders with `cd`, list files with `ls`, print a file with `cat` and edit one with `nano`. The course explains every other term the first time it appears.

The course is the third part of the YAML & Config Fundamentals track. At the end of the whole track, you can write valid YAML, spot its common traps, check a file with a linter and a schema, and read the configuration files of containers and Kubernetes. This part adds the checking and the querying.

## What you will be able to do

When you finish this course, you will be able to:

- Run `yamllint` on a YAML file, read its report and fix each problem.
- Change the rules of `yamllint` with a configuration file, and explain why it warns about values such as `yes` and `no`.
- Read, filter and select values with `jq` in JSON and with `yq` in YAML.
- Change, add and delete values in a YAML file with `yq`, without losing its comments.
- Explain what a JSON Schema is, and validate a YAML or JSON file against one with `check-jsonschema`.
- Say what `kubeconform` checks in a Kubernetes manifest.

## Words you will see

A few words come back on almost every page. The course uses the real technical terms, because these are the words you meet in tool output, in the documentation and in other people's projects.

- **Linter:** a program that reads a file and reports lines that break a style or safety rule, even when the file parses.
- **Query:** an expression that picks values out of a document, such as `.stations[0].name`.
- **Schema:** a file that describes what valid data looks like: which keys must be there, and which type each value has.
- **Validate:** check a document against a schema, and report every place where it does not match.

Each module defines the other terms it needs when they first appear.

## The examples

The examples use a few small, made-up services with short names: `probe`, `relay`, `bridge` and `scout`. The people in the examples have made-up names too, such as Nova Reyes and Kai Okafor. The names have no technical meaning. They are just easy to tell apart in a file or in a command.

In a lab, the work folder gets a number at the end, for example `probe-162-010-01-01`, so that each lab has its own folder.

## How the course is laid out

The course has one section with a short introduction and a few modules. Each module covers one topic. A module has four kinds of pages. The landing page lists the goals, what you should know first and the order of the parts. The parts do the real teaching, one idea per part. A graded lab comes right after the part it practises. The summary page closes the module and repeats the key ideas.

Each module comes with a playground. A playground is a private, ungraded practice machine that runs on your computer. It is a small Linux virtual machine (a complete computer simulated by a program on your real computer) with the YAML and JSON tools already installed. You use it to follow the hands-on steps in the parts. Labs run in their own separate machine, so you can try things in the playground without any risk to your lab score.

## How to read a page

Each part reads like a short chapter of a book. It opens with the problem it solves, explains how the format or the tool handles it, and then shows it on the playground. You run each command yourself and compare your output with the output on the page. Allow about 15 minutes per part, including the hands-on steps.

Each part ends with a "Common pitfalls" box. It lists the mistakes people make most often with that topic. Read it carefully, because the labs check exactly these details.

When you reach a lab, try to solve the task on your own first. The task says what you start with, what to do and how you know you are done. The platform checks your work when you submit. Open the solution only when you are done or truly stuck.

Ready? The next page shows you how to set up your machine for the course.
