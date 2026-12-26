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
require "org/allbinary/graphics/color/ColorCompositeInterface"
require "org/allbinary/animation/IndexedAnimationInterface"

module ::Org; module Allbinary; module Animation

module VectorAnimationInterface
    include IndexedAnimationInterface
    include ::Org::Allbinary::Graphics::Color::ColorCompositeInterface
    

    def getPoints(frame)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPoints, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
end

end; end; end

