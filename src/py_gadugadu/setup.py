from setuptools import find_packages, setup

package_name = 'py_gadugadu'

setup(
    name=package_name,
    version='0.0.0',
    packages=find_packages(exclude=['test']),
    data_files=[
        ('share/ament_index/resource_index/packages',
            ['resource/' + package_name]),
        ('share/' + package_name, ['package.xml']),
    ],
    package_data={'': ['py.typed']},
    install_requires=['setuptools'],
    zip_safe=True,
    maintainer='sz3kz',
    maintainer_email='139809645+sz3kz@users.noreply.github.com',
    description='Zadanie Rekrutacyjne: Gadula i Sluchacz',
    license='Apache-2.0',
    extras_require={
        'test': [
            'pytest',
        ],
    },
    entry_points={
        'console_scripts': [
            'gadula = py_gadugadu.publisher_member_function:main',
            'listener = py_gadugadu.subscriber_member_function:main',
        ],
    },
)
