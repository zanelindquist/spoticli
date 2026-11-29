PROJECT_ROOT="$(dirname "$(dirname "$(realpath "$0")")")"

folders=$(find "$PROJECT_ROOT/data/sessions/" -mindepth 1 -maxdepth 1 -type d -mmin +60)

for folder in ${folders[@]}; do
    rm -rf "$folder"
done
