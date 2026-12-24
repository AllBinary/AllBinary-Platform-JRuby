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
# package org.allbinary.graphics

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/graphics/ScreenListenerInterface"

module ::Org; module Allbinary; module Graphics

class ScreenEmptyListener
    include ScreenListenerInterface
    

    def onFullScreen(isFullScreen)
    end
    java_overload :onFullScreen, 1
    

    def onFullScreenDisplay()
    end
    java_overload :onFullScreenDisplay, 0
end

end; end; end

