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
# package org.allbinary.animation.transition.shake

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Animation; module Transition; module Shake

class ShakeAnimationListener
    

    def onSmallShakeEvent()
    end
    

    def onMediumShakeEvent()
    end
    

    def onLargeShakeEvent()
    end
    

    def onShakeEvent(shakeEvent)
    end
    

    def getType()
        return 0
    end
end

autoload :ShakeEvent, "org/allbinary/animation/transition/shake/ShakeEvent" unless const_defined?(:ShakeEvent, false)

end; end; end; end; end

