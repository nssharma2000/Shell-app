
url="https://www.amfiindia.com/spages/NAVAll.txt"
output="nav_data.tsv"

curl -s "$url" | awk -F ';' '
NR > 1 && NF >= 5 { 
    scheme=$4
    nav=$5
    if (scheme != "" && nav != "")
        print scheme "\t" nav
}' > "$output"