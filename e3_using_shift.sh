# Using shift to shift the arguments
while [ $# -gt 0 ]; do
    echo "Argument: $1"
    shift  # Moves to the next argument
done

# Using getopt
OPTIONS=$(getopt -o ab:c --long alpha,beta:,gamma -- "$@")
eval set -- "$OPTIONS"

echo $1

while [ $# -gt 0 ]; do
  case "$1" in
    -a|--alpha) echo "Option alpha"; shift ;;
    -b|--beta) echo "Option beta with value $2"; shift 2 ;;
    --gamma) echo "Option gamma"; shift ;;
    --) shift; break ;;
    *) break ;;
  esac
done
