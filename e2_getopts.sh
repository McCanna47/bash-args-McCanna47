# Using getopts to parse arguments
while getopts "a:b:c" opt; do
  case $opt in
    a) echo "Option -a with value $OPTARG";;
    b) echo "Option -b with value $OPTARG";;
    c) echo "Option -c was provided";;
    \?) echo "Invalid option: -$OPTARG";;
    : ) echo "Option -$OPTARG requires an argument.";;
  esac
done
