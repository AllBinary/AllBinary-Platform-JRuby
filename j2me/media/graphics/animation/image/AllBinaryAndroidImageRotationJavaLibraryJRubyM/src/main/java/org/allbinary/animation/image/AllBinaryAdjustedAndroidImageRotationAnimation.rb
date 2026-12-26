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
# package org.allbinary.animation.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/animation/image/AllBinaryFlickerAndroidImageRotationAnimation"

module ::Org; module Allbinary; module Animation; module Image

class AllBinaryAdjustedAndroidImageRotationAnimation < AllBinaryFlickerAndroidImageRotationAnimation
    attr_accessor :dx, :dy

    def jfields_org_allbinary_animation_image_AllBinaryAdjustedAndroidImageRotationAnimation
        @dx = 0 unless instance_variable_defined?(:@dx)
        @dy = 0 unless instance_variable_defined?(:@dy)
    end
    

    def initialize(originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior)
        super(originalImage, image, angleInfo, totalAngle, animationBehavior)
        jfields_org_allbinary_animation_image_AllBinaryAdjustedAndroidImageRotationAnimation
        self.init(dx, dy)
    end
    

    # throws Exception
    def init(dx, dy)
        @dx = dx
        @dy = dy
    end
    java_overload :init, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    def setDx(dx)
        @dx = dx
    end
    java_overload :setDx, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def getDx()
        return @dx
    end
    java_overload :getDx, 0
    

    def setDy(dy)
        @dy = dy
    end
    java_overload :setDy, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def getDy()
        return @dy
    end
    java_overload :getDy, 0
    

    def paintXY(graphics, x, y)
        AllBinaryAdjustedAndroidImageRotationAnimation.superclass.java_super_method(:paintXY, 3).bind(self).call(graphics, ((((x + @dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), ((((y + @dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    end
    java_overload :paintXY, 3, -> { [::Javax::Microedition::Lcdui::Graphics, nil, nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Microedition::Lcdui::Graphics)) && java_overload_args[1].is_a?(::Integer) && java_overload_args[2].is_a?(::Integer) end
end

module ::Javax; module Microedition; module Lcdui; autoload :Graphics, "javax/microedition/lcdui/Graphics" unless const_defined?(:Graphics, false); end; end; end
module ::Javax; module Microedition; module Lcdui; autoload :Image, "javax/microedition/lcdui/Image" unless const_defined?(:Image, false); end; end; end
module ::Org; module Allbinary; module Animation; autoload :AnimationBehavior, "org/allbinary/animation/AnimationBehavior" unless const_defined?(:AnimationBehavior, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :AngleInfo, "org/allbinary/math/AngleInfo" unless const_defined?(:AngleInfo, false); end; end; end

end; end; end; end

