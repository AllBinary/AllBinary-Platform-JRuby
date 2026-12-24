# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.device

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Device

class OpenGLESGraphicsFactory
    

    def getOpenGLESGraphicsInstance()
        return OpenGLESNullGraphicsFactory.getInstance()
    end
end

autoload :OpenGLESGraphics, "org/allbinary/device/OpenGLESGraphics" unless const_defined?(:OpenGLESGraphics, false)
autoload :OpenGLESNullGraphicsFactory, "org/allbinary/device/OpenGLESNullGraphicsFactory" unless const_defined?(:OpenGLESNullGraphicsFactory, false)

end; end; end

