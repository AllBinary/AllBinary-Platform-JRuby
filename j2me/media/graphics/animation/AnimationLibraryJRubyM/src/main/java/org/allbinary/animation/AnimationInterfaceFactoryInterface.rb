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
require "org/allbinary/animation/BasicAnimationInterfaceFactoryInterface"

module ::Org; module Allbinary; module Animation

module AnimationInterfaceFactoryInterface
    include BasicAnimationInterfaceFactoryInterface
    

    # throws Exception
    def getInstance(instanceId)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getInstance, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def setInitialScale(scaleProperties)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setInitialScale, 1, -> { [::Org::Allbinary::Media::ScaleProperties] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::ScaleProperties)) end
end

module ::Org; module Allbinary; module Media; autoload :ScaleProperties, "org/allbinary/media/ScaleProperties" unless const_defined?(:ScaleProperties, false); end; end; end
autoload :Animation, "org/allbinary/animation/Animation" unless const_defined?(:Animation, false)

end; end; end

