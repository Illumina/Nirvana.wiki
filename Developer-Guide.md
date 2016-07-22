This guide provides:
* protocols for contributing new or modified methods
* high-level architectural documentation

Information is added as pertinent questions/discussions come up in the contributor community,
so this guide is not intended to provide complete coverage of the above topics.

# Table of Contents
* [Scrum (agile development) ](#scrum-agile-development)
* [Developer environment](#developer-environment)
* [Coding conventions](#coding-conventions)
* [Git flow](#git-flow)
* [Unit testing](#unit-testing)
* [Continuous integration](#continuous-integration)
* [Portability](#portability)

# Scrum (agile development)

The development team uses Scrum agile development methodology. Our sprints are two weeks long and consistent of the four key ceremonies:

* sprint planning
* daily stand-ups
* sprint retrospective
* sprint review

For external developers interested in contributing to the project, we would be happy to invite you to these ceremonies. Please contact any of the team members and we'll make the necessary arrangements.

# Developer environment

## IDE

The development team is using Microsoft Visual Studio 2015 to develop Nirvana. Developers could in theory choose to use other C# IDEs such as [MonoDevelop](http://www.monodevelop.com/), [SharpDevelop](https://sourceforge.net/projects/sharpdevelop/), or [Project Rider](https://www.jetbrains.com/rider/). However, we have not evaluated those IDEs at the moment.

## Extensions

JetBrains makes an incredible Visual Studio extension called [ReSharper](https://www.jetbrains.com/resharper/). No other tool comes as close to helping developers produce clean C# code while offering powerful functionality to make refactoring a breeze. For our internal development team, we require the use of ReSharper.

# Coding conventions

We use the same coding conventions (naming, layout, and commenting conventions) as is used in Microsoft's [C# Coding Conventions Guide](https://msdn.microsoft.com/en-us/library/ff926074.aspx). The only exception to this is the variable naming scheme that ReSharper suggests (i.e. private class variables should begin with an underscore).

Here's a small example class that demonstrates most of these conventions:

```C#
using System;
using System.Collections.Generic;

namespace Demo
{
    public class Fibonacci
    {
        #region members

        private readonly List<int> _fibonacciSeries;
        public readonly string Description;

        #endregion

        /// <summary>
        /// constructor
        /// </summary>
        public Fibonacci(string description, int numValues)
        {
            Description = description;
            _fibonacciSeries = new List<int>(numValues);
            Calculate(numValues);
        }

        /// <summary>
        /// iteratively calculates the first n values of the Fibonacci series
        /// </summary>
        private void Calculate(int numValues)
        {
            int a = 1, b = 1;

            _fibonacciSeries.Add(a);
            _fibonacciSeries.Add(b);

            for (int i = 2; i < numValues; i++)
            {
                int sum = a + b;
                _fibonacciSeries.Add(sum);
                a = b;
                b = sum;
            }
        }

        /// <summary>
        /// displays all the calculated values of our fibonacci series
        /// </summary>
        public void Display()
        {
            Console.WriteLine($"{Description}:");
            foreach(var value in _fibonacciSeries) Console.Write($"{value} ");
            Console.WriteLine();
        }

        /// <summary>
        /// displays the nth calculated value of our fibonacci series
        /// </summary>
        public void Display(int index)
        {
            if ((index < 1) || (index > _fibonacciSeries.Count))
            {
                throw new ArgumentOutOfRangeException(nameof(index));
            }

            Console.WriteLine($"{Description}: {_fibonacciSeries[index - 1]}");
        }
    }
}
```

# Git flow

# Unit testing

# Continuous integration

# Portability
