# Requirements

Feed publishing
Feed retrieval
Notifications, analytics service, etc

High availability
Minimal latency

## Estimated Traffic

### DAU: #, Activity by behavior

20m DAU
- Avg 5 posts/day

20m DAU * 5 posts/day ~= 100m posts/day
- 1k posts/s

100 : 1 read to write ~= 100,000 reads/s

### What are we transmitting?

Post ~= 100 bytes -> 10 GB / day
- Larger posts? Not just text? Need a CDN and we'll load additional media async w/ placeholders

Can it have more than one additional media type?

Will the feed be ordered by time? Popularity?

# Data

User
- id
- email

Posts
- id
- user_id
- content
- created_at
- special # jsonb

Followers
- id
- follower_id
- followed_id INDEX


# Create Post

POST endpoint - CREATE

def create(user_id, content, special)
  post = Posts.new(user_id, content, special)
  BatchNotifier(user_id, post.preview)
end

class BatchNotifier
  def notify(user_id, preview)
    followers = SELECT * from followers
                WHERE followers.followed_id = user_id

    followers.in_batches do |batch|
        async_batch_worker(batch, preview)
    end
  end
end

def async_batch_worker(user_batch, preview)
  user_batch.each do |user|
    async_notif(user, preview)
  end
end

def async notif(user_id, preview)
    # push notif to user w/ preview info
end

SELECT * from followers
WHERE followers.followed_id = user_id

---

GET /feed

def feed(auth_token, user_id)
  feed_tweets(user_id)
end


--- 

Is feed stored or computed at read?

On write
- If we store our feed, reads are incredibly fast
- Precomputing for inactive users is a waste
- Popular users are resource intensive

On read
- don't waste resources
- popular users aren't an issue
- reads are slower

Hybrid:
- Popular users -> read
- Regular users - write

# Architecture

user -> User service -> graph database
             -> cache -> user database
     -> News feed service -> news feed cache
     -> Tweet service -> tweet cache
              -> kafka -> notif service 
              -> tweet database

Analytics on UX

## Discussion

### State

The majority of services will be stateless:
If a user views their feed on their phone and then on their computer, it is okay if they both start at the top of the feed.
The client will manage the state

A stateful service that we could have would be if we wanted to sync state across devices / sessions when the user is working on creating content. This would be more than just having saved progress in a draft but would also open the user to the point in a multi-step process they were in. That said, that doesn't seem like great UX. Most likely, everything will be stateless.

### Multithreading

We'll need multiple instances of every service. The number of instances should be scalable based on request volume.

We'll want a background job processor like sidekiq or lambdas/sqs/etc on AWS that can take jobs of different types

### Databases

We'll want multiple copies of the posts database.
If a user is navigating to a post from a push notification, we need to consider the refresh lag of the databases. If a user can get a notification in 200ms after a post publishes, they click the notif within 2s, and we want the post to load correctly on the first try, a lag of 1 minute would be catastrophic.
If that's the case, we need to have notification navigation route through the primary DB



### Caching

Celebrities should have a cache for their recent posts so we don't need to hit the db for each of those requests. Especially if we allow more than text in posts.

Other trending posts should also be cached

It can be an LRU cache