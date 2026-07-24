posts = [
    {"user": "User123", "text": "This is a bad and toxic comment about school"},
    {"user": "User456", "text": "Have a great day everyone! Check this out http://example.com/news"},
    {"user": "User123", "text": "I hate this place, visit https://spamlink.com now"},
    {"user": "User789", "text": "Nice work on the project team"},
    {"user": "User456", "text": "This is toxic behavior, see www.badsite.com"},
    {"user": "User321", "text": "Loved the assembly today, thanks everyone"},
    {"user": "User123", "text": "You are bad and this is hate speech http://malicious.net"},
]

banned_words = ["bad", "toxic", "hate"]

links_found = []
user_flag_count = {}
cleaned_count = 0
blocked_count = 0
total_posts = len(posts)

for post in posts:
    user = post["user"]
    text = post["text"]

    if user not in user_flag_count:
        user_flag_count[user] = 0

    flagged = False
    for word in banned_words:
        if word in text:
            flagged = True
            text = text.replace(word, "***")

    words = text.split()
    for word in words:
        if word.startswith("http") or word.startswith("www."):
            links_found.append(word)

    if flagged:
        cleaned_count += 1
        user_flag_count[user] += 1
        blocked_count += 1

    post["text"] = text

with open("links_found.txt", "w") as f:
    for link in links_found:
        f.write(link + "\n")

print("SAFE VERSION OF POSTS")
print("-" * 40)
for post in posts:
    print(f"{post['user']}: {post['text']}")

print("\nUSER FLAG SUMMARY")
print("-" * 40)
for user, count in user_flag_count.items():
    print(f"{user}: {count}")

print("\nFINAL REPORT")
print("-" * 40)
print(f"Total Posts Screened: {total_posts} | Cleaned: {cleaned_count} | Blocked: {blocked_count}")
