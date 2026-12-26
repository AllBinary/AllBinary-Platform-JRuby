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
# package org.allbinary.media.image.analysis

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/awt/Color"
# require "java/awt/image/BufferedImage"

module ::Org; module Allbinary; module Media; module Image; module Analysis

class ImageAnalysis
    attr_accessor :logUtil

    def jfields_org_allbinary_media_image_analysis_ImageAnalysis
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_analysis_ImageAnalysis_instance
    end
    

    def initialize()
        jfields_org_allbinary_media_image_analysis_ImageAnalysis
    end
    

    # throws Exception
    def process(bufferedImageArray, colorRangeInterface)
        commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @logUtil.putF((::Org::Allbinary::StringPackage::CommonLabels.getInstance().START).java_text + (colorRangeInterface.to_s).java_text, self, commonStrings.PROCESS)
        imageAnalysisResultsArray = Array.new(bufferedImageArray.length, nil)
        index = 0
        while index < bufferedImageArray.length
            imageAnalysisResultsArray[index] = ImageAnalysis.process(bufferedImageArray[index], colorRangeInterface)
            index += 1
        end
        return imageAnalysisResultsArray
    end
    

    # throws Exception
    def self.process(bufferedImage, colorRangeInterface)
        imageAnalysisResults = ImageAnalysisResults.new()
        redTotal = 0
        greenTotal = 0
        blueTotal = 0
        indexY = 0
        while indexY < bufferedImage.getHeight()
            indexX = 0
            while indexX < bufferedImage.getWidth()
                keyInteger = (bufferedImage.getRGB(indexX, indexY)).to_s
                colorCacheable = ::Org::Allbinary::Graphics::Color::ColorCacheFactory.getInstance().get(keyInteger)
                color = colorCacheable.getColor()
                ImageAnalysis.processColorRangeResults(imageAnalysisResults, colorRangeInterface, color)
                ImageAnalysis.processImageColorResults(imageAnalysisResults.getImageColorResults(), colorRangeInterface, color)
                redTotal = ((jw = (redTotal + color.getRed())) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
                greenTotal = ((jw = (greenTotal + color.getGreen())) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
                blueTotal = ((jw = (blueTotal + color.getBlue())) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
                indexX += 1
            end
            indexY += 1
        end
        totalPixels = imageAnalysisResults.getImageColorRangeResults().getTotalPixelsChecked()
        colorAverage = imageAnalysisResults.getImageColorResults().getColorAverage()
        colorAverage.setAvgRed((redTotal).to_f / (totalPixels).to_f)
        colorAverage.setAvgGreen((greenTotal).to_f / (totalPixels).to_f)
        colorAverage.setAvgBlue((blueTotal).to_f / (totalPixels).to_f)
        return imageAnalysisResults
    end
    

    def self.processColorRangeResults(imageAnalysisResults, colorRangeInterface, color)
        if colorRangeInterface.isInRange(color)
            imageAnalysisResults.getImageColorRangeResults().addMatchingPixelsChecked()
        else
        end
        imageAnalysisResults.getImageColorRangeResults().addTotalPixelsChecked()
    end
    

    def self.processImageColorResults(imageColorResults, colorRangeInterface, color)
        if color.getRed() < imageColorResults.getColorRange().getMinRed()
            imageColorResults.getColorRange().setMinRed(color.getRed())
        end
        if color.getGreen() < imageColorResults.getColorRange().getMinGreen()
            imageColorResults.getColorRange().setMinGreen(color.getGreen())
        end
        if color.getBlue() < imageColorResults.getColorRange().getMinBlue()
            imageColorResults.getColorRange().setMinBlue(color.getBlue())
        end
        if color.getRed() > imageColorResults.getColorRange().getMaxRed()
            imageColorResults.getColorRange().setMaxRed(color.getRed())
        end
        if color.getGreen() > imageColorResults.getColorRange().getMaxGreen()
            imageColorResults.getColorRange().setMaxGreen(color.getGreen())
        end
        if color.getBlue() > imageColorResults.getColorRange().getMaxBlue()
            imageColorResults.getColorRange().setMaxBlue(color.getBlue())
        end
    end

    def self.instance()
        ImageAnalysis.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_analysis_ImageAnalysis_instance) ? @@jfields_org_allbinary_media_image_analysis_ImageAnalysis_instance : nil
    end

    def self.instance=(value)
        ImageAnalysis.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_analysis_ImageAnalysis_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_analysis_ImageAnalysis_instance = ImageAnalysis.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ImageAnalysis.java_static_fields
            return ImageAnalysis.const_get(name, false) if ImageAnalysis.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; module Color; autoload :ColorCacheFactory, "org/allbinary/graphics/color/ColorCacheFactory" unless const_defined?(:ColorCacheFactory, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Color; autoload :ColorCacheable, "org/allbinary/graphics/color/ColorCacheable" unless const_defined?(:ColorCacheable, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonLabels, "org/allbinary/string/CommonLabels" unless const_defined?(:CommonLabels, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
autoload :ColorAverage, "org/allbinary/media/image/analysis/ColorAverage" unless const_defined?(:ColorAverage, false)
autoload :ColorRangeInterface, "org/allbinary/media/image/analysis/ColorRangeInterface" unless const_defined?(:ColorRangeInterface, false)
autoload :ImageAnalysisResults, "org/allbinary/media/image/analysis/ImageAnalysisResults" unless const_defined?(:ImageAnalysisResults, false)
autoload :ImageColorResults, "org/allbinary/media/image/analysis/ImageColorResults" unless const_defined?(:ImageColorResults, false)

begin
    ImageAnalysis.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

