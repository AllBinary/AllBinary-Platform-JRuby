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
# package org.allbinary.media.image.comparison.motion

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/awt/Rectangle"
require "org/allbinary/media/image/comparison/motion/MotionRectangles"

module ::Org; module Allbinary; module Media; module Image; module Comparison; module Motion

class AllMotionRectangles < MotionRectangles
    

    def initialize(imageComparisonResult)
        super(NAME, imageComparisonResult)
        self.createMotionRectangles(imageComparisonResult)
    end
    

    # throws Exception
    def createMotionRectangles(imageComparisonInfo)
        vector = imageComparisonInfo.getNonMatchingPixelVector()
        size = vector.size()
        index = 0
        while index < size
            pixelDelta = vector.get(index)
            self.addPixelDeltaToAMotionRectangle(pixelDelta)
            index += 1
        end
    end
    java_overload :createMotionRectangles, 1, -> { [::Org::Allbinary::Media::Image::Comparison::ImageComparisonResult] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Image::Comparison::ImageComparisonResult)) end
    

    # throws Exception
    def addPixelDeltaToExistingMotionRectangle(pixelDelta)
        vector = self.getVector()
        size = vector.size()
        index = 0
        while index < size
            motionRectangle = vector.get(index)
            if shouldPixelDeltaPartOfMotionRectangle(motionRectangle, pixelDelta)
                newWidth = pixelDelta.getPoint().getX() - motionRectangle.getRectangle().x
                newHeight = pixelDelta.getPoint().getY() - motionRectangle.getRectangle().y
                if newWidth < motionRectangle.getRectangle().width
                    newWidth = motionRectangle.getRectangle().width
                end
                if newHeight < motionRectangle.getRectangle().height
                    newHeight = motionRectangle.getRectangle().height
                end
                motionRectangle.getRectangle().setSize(newWidth, newHeight)
                return true
            end
            index += 1
        end
        return false
    end
    java_overload :addPixelDeltaToExistingMotionRectangle, 1, -> { [::Org::Allbinary::Media::Image::Comparison::Pixel::PixelDelta] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Image::Comparison::Pixel::PixelDelta)) end
    

    # throws Exception
    def addPixelDeltaToAMotionRectangle(pixelDelta)
        if !(addPixelDeltaToExistingMotionRectangle(pixelDelta))
            newRectangle = Rectangle.new(pixelDelta.getPoint().getX(), pixelDelta.getPoint().getY(), 1, 1)
            motionRectangle = MotionRectangle.new(newRectangle)
            motionRectangle.getPixelDeltaVector().add(pixelDelta)
            self.getVector().add(motionRectangle)
        end
    end
    java_overload :addPixelDeltaToAMotionRectangle, 1, -> { [::Org::Allbinary::Media::Image::Comparison::Pixel::PixelDelta] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Media::Image::Comparison::Pixel::PixelDelta)) end
    

    # throws Exception
    def shouldPixelDeltaPartOfMotionRectangle(motionRectangle, pixelDelta)
        isPixelLeftOfTheRectangle = false
        if motionRectangle.getRectangle().y > pixelDelta.getPoint().getY()
            raise StandardError.new("PixelAboveTheRectangle")
        end
        if motionRectangle.getRectangle().x > pixelDelta.getPoint().getX()
            isPixelLeftOfTheRectangle = true
        end
        if !(isPixelLeftOfTheRectangle)
            return self.isPixelDeltaLikelyPartOfMotionRectangle(motionRectangle, pixelDelta)
        end
        return false
    end
    java_overload :shouldPixelDeltaPartOfMotionRectangle, 2, -> { [MotionRectangle, ::Org::Allbinary::Media::Image::Comparison::Pixel::PixelDelta] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(MotionRectangle)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Media::Image::Comparison::Pixel::PixelDelta)) end
    

    # throws Exception
    def isPixelDeltaLikelyPartOfMotionRectangle(motionRectangle, pixelDelta)
        maxX = motionRectangle.getRectangle().x + motionRectangle.getRectangle().width
        maxY = motionRectangle.getRectangle().y + motionRectangle.getRectangle().height
        horizontalDistance = pixelDelta.getPoint().getX() - maxX
        verticalDistance = pixelDelta.getPoint().getY() - maxY
        if horizontalDistance < @MAX_PIXEL_DISTANCE_THRESHOLD && verticalDistance < @MAX_PIXEL_DISTANCE_THRESHOLD
            return true
        end
        return false
    end
    java_overload :isPixelDeltaLikelyPartOfMotionRectangle, 2, -> { [MotionRectangle, ::Org::Allbinary::Media::Image::Comparison::Pixel::PixelDelta] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(MotionRectangle)) && (java_overload_args[1].nil? || java_overload_args[1].is_a?(::Org::Allbinary::Media::Image::Comparison::Pixel::PixelDelta)) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:NAME, "allMotionRectangles_")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NAME].include?(name)
            AllMotionRectangles.java_static_fields
            return AllMotionRectangles.const_get(name, false) if AllMotionRectangles.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Media; module Image; module Comparison; autoload :ImageComparisonResult, "org/allbinary/media/image/comparison/ImageComparisonResult" unless const_defined?(:ImageComparisonResult, false); end; end; end; end; end
module ::Org; module Allbinary; module Media; module Image; module Comparison; module Pixel; autoload :PixelDelta, "org/allbinary/media/image/comparison/pixel/PixelDelta" unless const_defined?(:PixelDelta, false); end; end; end; end; end; end
autoload :MotionRectangle, "org/allbinary/media/image/comparison/motion/MotionRectangle" unless const_defined?(:MotionRectangle, false)

begin
    AllMotionRectangles.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

