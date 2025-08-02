import json
import os

# Determine the base path dynamically
base_path = os.path.dirname(os.path.abspath(__file__))
input_path = os.path.join(base_path, '..', '0_input', 'data.json')
output_path = os.path.join(base_path, '..', 'out_stage1.json')

# Load and validate data
with open(input_path) as f:
    data = json.load(f)

assert all('name' in person and 'age' in person for person in data)

with open(output_path, 'w') as f:
    json.dump(data, f)
