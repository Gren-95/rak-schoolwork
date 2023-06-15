#!/bin/bash
lines_in_file () {
cat "$file_loc" | wc -l
}

echo "Enter file path:"
read -r file_loc

num_liness=$( lines_in_file "$file_loc" )
echo The file "$file_loc" has "$num_liness" lines in it.