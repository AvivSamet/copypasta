output=$(curl -sS 'https://zenquotes.io/api/today')

quote=$(echo $output | jq .[].q)

author=$(echo $output | jq .[].a |  tr -d "\"")
str="$quote\n\n-$author"

echo $str | cowsay
