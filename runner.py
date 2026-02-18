import robot
import os

# Get the absolute path of the current script's folder
base_dir = os.path.dirname(os.path.abspath(__file__))
test_folder = os.path.join(base_dir, "Test")
output_folder = os.path.join(base_dir, "Output")

robot.run(test_folder,
          outputdir=output_folder,
          include="Sanity_Testing")

print(f"Check your results here: {os.path.join(output_folder, 'report.html')}")