# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.image.opengles

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Image; module Opengles

class OpenGLESImageProperties
    attr_accessor :textureID, :scaleX, :scaleY, :scaleX2, :scaleY2, :angle, :redf, :greenf, :bluef, :alphaf

    def jfields_org_allbinary_image_opengles_OpenGLESImageProperties
        @textureID = -1
        @scaleX = 1.0
        @scaleY = 1.0
        @scaleX2 = 1.0
        @scaleY2 = 1.0
        @angle = 0 unless instance_variable_defined?(:@angle)
        @redf = 1.0
        @greenf = 1.0
        @bluef = 1.0
        @alphaf = 0.0 unless instance_variable_defined?(:@alphaf)
    end

    def initialize
        jfields_org_allbinary_image_opengles_OpenGLESImageProperties
    end
end

end; end; end; end

