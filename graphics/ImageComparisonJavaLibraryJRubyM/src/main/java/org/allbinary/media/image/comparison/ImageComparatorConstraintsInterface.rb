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
# package org.allbinary.media.image.comparison

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/awt/Rectangle"
# require "java/awt/Color"
# require "java/awt/image/BufferedImage"

module ::Org; module Allbinary; module Media; module Image; module Comparison

module ImageComparatorConstraintsInterface
    

    def getMaxNonMatchingPixelDeltas()
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def isCollisionWithAvoidRectangles_j1_1(rectangle)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload_classes(:isCollisionWithAvoidRectangles_j1_1) { [nil] }
    

    def isCollisionWithAvoidRectangles_j1_2(point)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload_classes(:isCollisionWithAvoidRectangles_j1_2) { [::Org::Allbinary::Graphics::GPoint] }

    def isCollisionWithAvoidRectangles(*java_overload_args)
        return isCollisionWithAvoidRectangles_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method isCollisionWithAvoidRectangles takes #{java_overload_args.length} arguments"
    end

    def isCollisionWithAvoidRectangles_j1(*java_overload_args)
        java_m = 0
        java_n = 0
        (java_n += 1; java_m = 1) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array))
        (java_n += 1; java_m = 2) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::GPoint))
        if java_n > 1
            java_m = JavaOverloadPick.cached((::Module === self ? self : self.class), :isCollisionWithAvoidRectangles_j1, java_overload_args) do
                java_p = nil
                java_p = JavaOverloadPick.better(java_p, 1, [nil]) if true && !(java_overload_args[0].is_a?(::Numeric) || java_overload_args[0] == true || java_overload_args[0] == false || java_overload_args[0].is_a?(::Array))
                java_p = JavaOverloadPick.better(java_p, 2, [::Org::Allbinary::Graphics::GPoint]) if true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Graphics::GPoint))
                java_p[0]
            end
        end
        return isCollisionWithAvoidRectangles_j1_1(*java_overload_args) if java_m == 1
        return isCollisionWithAvoidRectangles_j1_2(*java_overload_args) if java_m == 2
        return isCollisionWithAvoidRectangles_j1_2(*java_overload_args)
    end
    

    def isColorAllowed(frame, point, color)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    # throws Exception
    def isImageValid(bufferedImage)
        return super if defined?(super)
        raise NotImplementedError
    end
    

    def isFrameAllowed(frame)
        return super if defined?(super)
        raise NotImplementedError
    end
end

module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end

end; end; end; end; end

