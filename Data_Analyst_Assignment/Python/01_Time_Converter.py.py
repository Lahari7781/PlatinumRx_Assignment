
minutes = 130

hours = minutes // 60
mins = minutes % 60

print(hours, "hrs", mins, "minutes")

s = "programming"
result = ""

for ch in s:
    if ch not in result:
        result += ch

print(result)