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
require "org/allbinary/animation/transition/shake/ShakeAnimationListener"

module ::Org; module Allbinary; module Animation; module Transition; module Shake

class NoShakeAnimationListener < ShakeAnimationListener

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NO_SHAKE_ANIMATION_LISTENER, NoShakeAnimationListener.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NO_SHAKE_ANIMATION_LISTENER].include?(name)
            NoShakeAnimationListener.java_static_fields
            return NoShakeAnimationListener.const_get(name, false) if NoShakeAnimationListener.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NoShakeAnimationListener.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

