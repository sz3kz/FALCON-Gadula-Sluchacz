# Copyright 2016 Open Source Robotics Foundation, Inc.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

import rclpy
from rclpy.executors import ExternalShutdownException
from rclpy.node import Node

from std_msgs.msg import String

# Define a Node
class Talker(Node): 

    def __init__(self):

        # Call Node() constructor and assign name to node: "gadula"
        super().__init__('gadula')

        # Define node output: 
        # * Node sends data of type: "String"
        # * Node sends data to topic: "muwnica"
        # * Node queues up 10 to data messages
        self.publisher_ = self.create_publisher(String, 'muwnica', 10)

        # Define period between sending data: 1 [seconds]
        timer_period = 1

        # Declare a timer: a system that:
        # * executes a function (self.timer_callback),
        # * every x (timer_period) seconds.
        self.timer = self.create_timer(timer_period, self.timer_callback)

        # Initialize message counter
        self.message_counter = 0

    def timer_callback(self):

        msg = String()
        msg.data = f'Dron gotowy do startu. ID: [{self.message_counter}]'

        # send message to topic
        self.publisher_.publish(msg)

        # Internally log the sending of message to the topic (seen in terminal?)
        # self.get_logger().info(f'GADULA PUBLISHED TO MUWNICA: "{msg.data}"')

        # Increment iteration
        self.message_counter += 1


def main(args=None):
    try:
        with rclpy.init(args=args):
            minimal_publisher = Talker()
            rclpy.spin(minimal_publisher)
    except (KeyboardInterrupt, ExternalShutdownException):
        pass


if __name__ == '__main__':
    main()
