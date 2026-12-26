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
# package org.allbinary.graphics.threed

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Threed

class GLHolder
    attr_accessor :isCreated

    def jfields_org_allbinary_graphics_threed_GLHolder
        @isCreated = true
    end
    

    def initialize()
        jfields_org_allbinary_graphics_threed_GLHolder
    end
    

    def runOnSurfaceCreated(renderer)
    end
    

    def runOnSurfaceChanged(renderer, width, height)
    end
    

    def run(renderer)
    end
end

end; end; end; end

