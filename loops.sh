echo "Enter a number: "
read num
if [ $num -gt 0 ]; then
  echo "Number is positive"
elif [ $num -lt 0 ]; then
  echo "Number is negative"
else
  echo "Number  is zero"
fi
echo
echo "Multiplication table of $num:"

for i in 1 2 3 4 5 6 7 8 9 10; do
  result=$((num * i))
  echo "$num x $i = $result"
done
echo
echo "Countdown 5 to 1:"
count=5

while [ $count -ge 1 ]; do
  echo $count
  count=$((count - 1))
done
