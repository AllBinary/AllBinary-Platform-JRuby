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
# package org.allbinary.animation.caption

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/Animation"

module ::Org; module Allbinary; module Animation; module Caption

class CaptionAnimationHelperBase < ::Org::Allbinary::Animation::Animation
    

    def isShowing()
        return false
    end
    java_overload :isShowing, 0
    

    def tick()
    end
    java_overload :tick, 0
    

    def update(message, basicColor)
    end
    java_overload :update, 2, -> { [nil, ::Org::Allbinary::Graphics::Color::BasicColor] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Graphics::Color::BasicColor)) end
    

    def paintXY(graphics, x, y)
    end
    java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:INSTANCE, CaptionAnimationHelperBase.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:INSTANCE].include?(name)
            CaptionAnimationHelperBase.java_static_fields
            return CaptionAnimationHelperBase.const_get(name, false) if CaptionAnimationHelperBase.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :BasicColor, "org/allbinary/graphics/color/BasicColor" unless const_defined?(:BasicColor, false); end; end; end; end

begin
    CaptionAnimationHelperBase.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

