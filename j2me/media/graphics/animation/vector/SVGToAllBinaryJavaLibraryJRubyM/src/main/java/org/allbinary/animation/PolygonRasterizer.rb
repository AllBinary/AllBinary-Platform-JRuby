# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.animation

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Animation

class PolygonRasterizer
    

    def self.getInstance()
        return @@jfields_org_allbinary_animation_PolygonRasterizer_instance
    end
    

    def getPixelBuffer(svgPath, pathX, pathY, pixelBuffer, width, height)
        pointCount = PathParser.parsePath(svgPath, pathX, pathY, pathX.length)
        i = 0
        while i < pixelBuffer.length
            pixelBuffer[i] = (0xFFFFFFFF - 0x100000000)
            i += 1
        end
        PolygonRasterizer.getInstance().fillPolygon(pathX, pathY, pointCount, pixelBuffer, width, height, (0xFFFF00FF - 0x100000000))
        return pixelBuffer
    end
    

    def fillPolygon(polyX, polyY, numPoints, buffer, width, height, colorRGB)
        if numPoints < 3
            return
        end
        fixedPoint = FixedPoint.getInstance()
        x = (Array.new(numPoints, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        y = (Array.new(numPoints, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        minY = height
        maxY = 0
        i = 0
        while i < numPoints
            x[i] = fixedPoint.toInt(polyX[i])
            y[i] = fixedPoint.toInt(polyY[i])
            if y[i] < minY
                minY = y[i]
            end
            if y[i] > maxY
                maxY = y[i]
            end
            i += 1
        end
        if minY < 0
            minY = 0
        end
        if maxY >= height
            maxY = ((((height - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        scanlineX = (Array.new(numPoints, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        scanY = minY
        while scanY <= maxY
            intersectCount = 0
            i = 0
            while i < numPoints
                next_ = ((((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).java_rem(numPoints)
                x1 = x[i]
                y1 = y[i]
                x2 = x[next_]
                y2 = y[next_]
                if (y1 < scanY && y2 >= scanY) || (y2 < scanY && y1 >= scanY)
                    if y2 != y1
                        interX = ((((x1 + ((((((scanY - y1) * (x2 - x1)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)).java_idiv((((((y2 - y1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                        (java_aN67426 = scanlineX; java_iN67426 = (jp = intersectCount; intersectCount = ((((intersectCount + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN67426[java_iN67426] = interX)
                    end
                end
                i += 1
            end
            i = 0
            while i < ((((intersectCount - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                j = ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while j < intersectCount
                    if scanlineX[i] > scanlineX[j]
                        temp = scanlineX[i]
                        scanlineX[i] = scanlineX[j]
                        scanlineX[j] = temp
                    end
                    j += 1
                end
                i += 1
            end
            i = 0
            while i < intersectCount
                if ((((i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) >= intersectCount
                    break
                end
                startX = scanlineX[i]
                endX = scanlineX[i + 1]
                if startX < 0
                    startX = 0
                end
                if endX >= width
                    endX = ((((width - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                rowOffset = ((((scanY * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                pixelX = startX
                while pixelX <= endX
                    buffer[rowOffset + pixelX] = colorRGB
                    pixelX = ((((pixelX + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                end
                i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            end
            scanY = ((((scanY + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def main(args)
        width = 100
        height = 100
        pathX = (Array.new(200, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        pathY = (Array.new(200, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        pixelBuffer = (Array.new(((((width * height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        svgPath = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z"
        PolygonRasterizer.getInstance().getPixelBuffer(svgPath, pathX, pathY, pixelBuffer, width, height)
    end

    def self.instance()
        PolygonRasterizer.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_PolygonRasterizer_instance) ? @@jfields_org_allbinary_animation_PolygonRasterizer_instance : nil
    end

    def self.instance=(value)
        PolygonRasterizer.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_PolygonRasterizer_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_animation_PolygonRasterizer_instance = PolygonRasterizer.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PolygonRasterizer.java_static_fields
            return PolygonRasterizer.const_get(name, false) if PolygonRasterizer.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :FixedPoint, "org/allbinary/animation/FixedPoint" unless const_defined?(:FixedPoint, false)
autoload :PathParser, "org/allbinary/animation/PathParser" unless const_defined?(:PathParser, false)

begin
    PolygonRasterizer.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

