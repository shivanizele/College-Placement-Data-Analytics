
import pandas as pd

df = pd.read_csv('../data/placement_data.csv')

# Placement Percentage by Branch
placement_rate = df[df['Package'] > 0].groupby('Branch').size()
print("Placement Rate by Branch:")
print(placement_rate)

# Average Package by Skill
avg_package = df.groupby('Skill')['Package'].mean()
print("\nAverage Package by Skill:")
print(avg_package)

# Internship Impact
internship = df.groupby('Internship')['Package'].mean()
print("\nInternship Impact on Package:")
print(internship)
