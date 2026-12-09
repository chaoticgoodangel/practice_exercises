# Requirements

## Functional

Given a long URL, create a short URL
Given a short URL, redirect to a long URL

## Non-functional

Very low latency
Very high availability

## Outside scope

Updating/deleting URLs

# Estimations

How many URLs do we want to support?
Do we want to allow special characters?
- For this, let's say alphanumeric only

What is a "short" URL?
- Adults can remember up to ~7 digits. Even though these don't need to be remembered, it's a decent definition
- Total possibilities = (26 + 26 + 10) ^ 7 ~= 3.5t

Read to write ratio?

# API Design

POST /create-url?longURL=abc\.com
status 201

GET /{short-url}
301


# Basic Implementation - My version

Includes additional requirement that the order of URL entry not be enumerable

## Tables

urls
id - pk
short_url - str < indexed
long_url - str < could be indexed but less important

## Generation

Use a random generator with the length and character restrictions

Check if the URL is already in the database. If so, generate a new URL

Keep track of when URL was checked in database 

After saving the URL, we need to do a follow up check of records created after our generation ran to ensure there are no conflicts. With race conditions, the same URL could've been created within ms of ours.

## Write scalability

If we want writes to be scalable, a web server will have a fixed range of characters that it can start with.

We should have a process to regularly monitor availability for given ranges and redistribute server ranges accordingly.

## Pros/Cons

Super easy, super fast...unless...
The more URLs we store, the more likely it is that we'll run into a conflict.
Due to the nature of randomness, generating a new URL could take infinite time.

(Updated note: Preventing predictable URLs could also be done by adding a random suffix or prefix to the URL)

# Basic Implementation - Guide version

Even more basic!

Client -> Load Balancer -> Web server <-> Count cache
                                       -> Database

Web server requests count from count cache, converts number into base 62, new value used as the URL and stored in database

## Pros / Cons

Cannot handle scaling. Also everything is a single point of failure.

# Advanced Implementation - Guide version

Client -> Load Balancer -> Web servers <-> Cache
                                        -> Database
Where web servers have assigned ranges (0-1m, 1-2m, 2-3m, etc)


# Additional Discussion

## Premium

If we want to vary our business model, we could offer shorter URLs for a small premium. This would also increase the # of URL options we have.

## Database Copies + Cache

We'll want read copies of our databases.

To get around the situation where a user generates a URL, shares it out, and someone immediately navigates to it (or the user just tests it themself), we'll store newly created URLs in a cache up to a given buffer around our read replica copy delay.

We could also have an LRU cache for popular URLs that does not have an expiration date