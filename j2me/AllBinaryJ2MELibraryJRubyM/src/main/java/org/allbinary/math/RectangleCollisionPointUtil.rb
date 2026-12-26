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
# package org.allbinary.math

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module MathPackage

class RectangleCollisionPointUtil
    

    def initialize()
    end
    

    def self.allPointsInside(rectX1, rectY1, rectX2, rectY2, list)
        rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        point = nil
        index = list.size()
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            point = list.objectArray[index]
            if !(rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, point.getX(), point.getY()))
                return false
            end
        end
        return true
    end
    

    def self.allPointsInsideCell(rectX1, rectY1, rectX2, rectY2, list, xCellSize, yCellSize)
        rectangleCollisionUtil = RectangleCollisionUtil.getInstance()
        point = nil
        index = list.size()
        while (index = ((((index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)) >= 0
            point = list.objectArray[index]
            if !(rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, point.getX() * xCellSize, point.getY() * yCellSize))
                return false
            end
        end
        return true
    end
end

module ::Org; module Allbinary; module Graphics; autoload :GPoint, "org/allbinary/graphics/GPoint" unless const_defined?(:GPoint, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
autoload :RectangleCollisionUtil, "org/allbinary/math/RectangleCollisionUtil" unless const_defined?(:RectangleCollisionUtil, false)

end; end; end

