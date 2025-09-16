#!/bin/bash


# Copyright (c) 2025 CairBin
# 
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
# 
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
# 
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.


if ((${EUID:-0} || "$(id -u)")); then
  echo -e "\033[31mPermession denied: Please execute install.sh with root.\033[0m"
  exit 1
else
  echo -e "Installing plymouth theme: mikuboot..."
  cp -iRv mikuboot /usr/share/plymouth/themes/
  update-alternatives --install /usr/share/plymouth/themes/default.plymouth default.plymouth /usr/share/plymouth/themes/mikuboot/mikuboot.plymouth 100
  echo -e "The theme priority is set to 100."
  sleep 1.0
  echo -e "Updating alternatives..."
  echo -e "Please select the number of plymouth theme (Mikuboot):"
  update-alternatives --config default.plymouth
  update-initramfs -u -k all
  sleep 0.5
  echo -e "\033[32mFinish~~\033[0m"
fi
