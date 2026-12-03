echo "Count this install as updated, so the bar keeps watching only SigmaOS"

# Until a user's first sigmaos update, the bar's update icon shows for any
# package update. This install has been updated already.
sigmaos-done mark first-update
