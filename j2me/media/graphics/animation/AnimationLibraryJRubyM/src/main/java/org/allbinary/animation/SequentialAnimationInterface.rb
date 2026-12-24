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
# package org.allbinary.animation

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/AnimationInterface"
require "org/allbinary/animation/SequenceInterface"

module ::Org; module Allbinary; module Animation

module SequentialAnimationInterface
    include AnimationInterface
    include SequenceInterface
    

    def getSize()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getSize, 0
    

    def previousFrame()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :previousFrame, 0
end

end; end; end

