# 
# AllBinary Open License Version 1 
# Copyright (c) 2007 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.input.motion.button

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/input/motion/button/BaseTouchInput"

module ::Org; module Allbinary; module Input; module Motion; module Button

class TouchButtonsListBuilder < BaseTouchInput
    attr_accessor :baseTouchInputList

    def jfields_org_allbinary_input_motion_button_TouchButtonsListBuilder
        @baseTouchInputList = ::Org::Allbinary::Util::BasicArrayListD.new()
    end

    def initialize
        super()
        jfields_org_allbinary_input_motion_button_TouchButtonsListBuilder
    end
    

    def addList(list)
        size = @baseTouchInputList.size()
        baseTouchInput = nil
        index = 0
        while index < size
            baseTouchInput = @baseTouchInputList.get(index)
            list.addAllList(baseTouchInput.getList())
            index += 1
        end
    end
    java_overload :addList, 1, -> { [::Org::Allbinary::Util::BasicArrayList] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Util::BasicArrayList)) end
    

    def add(baseTouchInput)
        @baseTouchInputList.add(baseTouchInput)
    end
    java_overload :add, 1, -> { [BaseTouchInput] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(BaseTouchInput)) end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end

end; end; end; end; end

