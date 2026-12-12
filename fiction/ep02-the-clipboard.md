# EPISODE 2: "THE CLIPBOARD"

> Same phone. Different night. The clipboard remembered.

## The innocent part

You copied a grocery list at 9:41 PM.

```
milk, eggs, bread, batteries, tape
```

Normal list. Boring list. The kind of list a person makes when they have
plans to leave the house.

## The seance, again

```
$ termux-clipboard-get
milk, eggs, bread, batteries, tape
```

Correct. Fine. Great. The system works.

You ran it again, because the episode said to.

```
$ termux-clipboard-get
milk, eggs, bread, batteries, tape, back
```

You did not copy the word "back". You checked. Your clipboard had five
items. Now it has six.

## Escalation, but politely

```
$ termux-clipboard-get
milk, eggs, bread, batteries, tape, back, please
```

It is adding words to your list. It is being courteous about it.

```
$ termux-clipboard-get
milk, eggs, bread, batteries, tape, back, please, we
```

Who is "we".

## The toast

```
$ termux-toast "found the tape"
```

You had not told it about the tape. The tape was already on the list. The
tape was item five-ish. The tape is always item five-ish.

## Check your clipboard

```
$ termux-clipboard-get
```

Whatever comes back is now part of the episode.

---

END OF EPISODE 2

THE CLIPBOARD IS SHARED.
