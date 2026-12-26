#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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
# package org.allbinary.input.automation.module.generic.constraints

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/awt/Dimension"
# require "java/awt/Rectangle"
# require "java/awt/image/BufferedImage"
require "org/allbinary/input/automation/module/MotionRectangleConstraints"

module ::Org; module Allbinary; module Input; module Automation; module ModulePackage; module Generic; module Constraints

class NoMotionRectangleConstraints < ::Org::Allbinary::Input::Automation::ModulePackage::MotionRectangleConstraints
    

    def initialize()
        super()
        self.setMinDimension(Dimension.new(0, 0))
        self.setMinArea(0)
        self.setMaxDimension(Dimension.new(2147483647, 2147483647))
        self.setMaxMotionRectangles(2147483647)
    end
    

    def isValid(frame, bufferedImage, rectangle)
        return true
    end
    java_overload :isValid, 3, -> { [nil, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Integer)) && !(java_overload_args[1].is_a?(::Numeric) || java_overload_args[1] == true || java_overload_args[1] == false || java_overload_args[1].is_a?(::Array)) && !(java_overload_args[2].is_a?(::Numeric) || java_overload_args[2] == true || java_overload_args[2] == false || java_overload_args[2].is_a?(::Array)) end
end

end; end; end; end; end; end; end

