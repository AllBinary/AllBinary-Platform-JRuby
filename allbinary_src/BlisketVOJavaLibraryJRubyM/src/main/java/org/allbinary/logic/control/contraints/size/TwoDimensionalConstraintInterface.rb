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
# package org.allbinary.logic.control.contraints.size

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module ControlPackage; module Contraints; module Size

module TwoDimensionalConstraintInterface
    

    def getHeight()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def getWidth()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def setHeight(heightSizeConstraintInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def setWidth(widthSizeConstraintInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
end

autoload :SizeConstraintInterface, "org/allbinary/logic/control/contraints/size/SizeConstraintInterface" unless const_defined?(:SizeConstraintInterface, false)

end; end; end; end; end; end

