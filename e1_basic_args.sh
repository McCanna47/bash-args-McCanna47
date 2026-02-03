# Positional Params
echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "Total number of arguments: $#"

# Looping through all the arguments
for arg in "$@"
do
    echo "Argument: $arg"
done

# Check for minimum number of arguments
if [ $# -lt 2 ]; then
  echo "Error: At least 2 arguments required"
  exit 1
fi

echo "First argument: $1"
echo "Second argument: $2"

# Usage message
display_usage() {
  echo "Usage: $0 <arg1> <arg2>"
}

if [ $# -lt 2 ]; then
  display_usage
  exit 1
fi
