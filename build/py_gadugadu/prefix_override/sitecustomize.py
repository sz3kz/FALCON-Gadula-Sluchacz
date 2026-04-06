import sys
if sys.prefix == '/usr':
    sys.real_prefix = sys.prefix
    sys.prefix = sys.exec_prefix = '/home/proxi/Desktop/ROS-Gadula-Sluchacz/install/py_gadugadu'
