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
# package org.allbinary.media.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/awt/Point"
# require "java/awt/Graphics2D"
# require "java/awt/image/BufferedImage"

module ::Org; module Allbinary; module Media; module Image

class ImagesRatioUtil
    attr_accessor :logUtil, :imageUtil

    def jfields_org_allbinary_media_image_ImagesRatioUtil
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @imageUtil = ImageUtil.getInstance()
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_media_image_ImagesRatioUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_media_image_ImagesRatioUtil
    end
    

    def isEqual(bufferedImageArray, totalImages)
        end_ = totalImages
        if bufferedImageArray.length < totalImages
            end_ = bufferedImageArray.length
        end
        ratio = ((bufferedImageArray[0].getWidth()).to_f / bufferedImageArray[0].getHeight())
        index = 1
        while index < end_
            if ratio != ((bufferedImageArray[index].getWidth()).to_f / bufferedImageArray[index].getHeight())
                return false
            end
            index += 1
        end
        return true
    end
    

    def getAverage(bufferedImageArray, totalImages)
        ratio = 0.0
        end_ = totalImages
        if bufferedImageArray.length < totalImages
            end_ = bufferedImageArray.length
        end
        index = 0
        while index < end_
            ratio += ((bufferedImageArray[index].getWidth()).to_f / bufferedImageArray[index].getHeight())
            index += 1
        end
        return (ratio / (end_).to_f)
    end
    

    # throws Exception
    def fudge_j2(bufferedImage, ratio)
        ratio = ratio.to_f
        imageRatio = ((bufferedImage.getWidth()).to_f / bufferedImage.getHeight())
        point = Point.new()
        newHeight = bufferedImage.getHeight()
        newWidth = bufferedImage.getWidth()
        if ratio > imageRatio
            newWidth = (((bufferedImage.getHeight()).to_f * ratio)).java_d2i
            point.x = ((newWidth - bufferedImage.getWidth())).java_div(2)
        else
            newHeight = (((bufferedImage.getWidth()).to_f / ratio)).java_d2i
            point.y = ((newHeight - bufferedImage.getHeight())).java_div(2)
        end
        commonLabels = ::Org::Allbinary::StringPackage::CommonLabels.getInstance()
        @logUtil.putF((commonLabels.WIDTH_LABEL).java_text + (bufferedImage.getWidth()).java_text + " newWidth: " + (newWidth).to_s + (commonLabels.HEIGHT_LABEL).java_text + (bufferedImage.getHeight()).java_text + " newHeight: " + (newHeight).to_s + " needed ratio: " + (((newWidth).to_f / (newHeight).to_f)).java_double_text, self, "fudge")
        newBufferedImage = @imageUtil.create(newWidth, newHeight)
        g = newBufferedImage.createGraphics()
        if point.x > 0
            firstColumnBufferedImage = bufferedImage.getSubimage(0, 0, 1, bufferedImage.getHeight())
            lastColumnBufferedImage = bufferedImage.getSubimage(bufferedImage.getWidth() - 1, 0, 1, bufferedImage.getHeight())
            @logUtil.putF("Draw some columns to fill in gap", self, "fudge")
            index = 0
            while index < point.x
                g.drawImage(firstColumnBufferedImage, index, 0, nil)
                g.drawImage(lastColumnBufferedImage, ((((newWidth - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, nil)
                index += 1
            end
        end
        if point.y > 0
            firstRowBufferedImage = bufferedImage.getSubimage(0, 0, bufferedImage.getWidth(), 1)
            lastRowBufferedImage = bufferedImage.getSubimage(0, bufferedImage.getHeight() - 1, bufferedImage.getWidth(), 1)
            @logUtil.putF("Draw some rows to fill in gap", self, "fudge")
            index = 0
            while index < point.y
                g.drawImage(firstRowBufferedImage, 0, index, nil)
                g.drawImage(lastRowBufferedImage, 0, ((((newHeight - index) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
                index += 1
            end
        end
        g.drawImage(bufferedImage, point.x, point.y, bufferedImage.getWidth(), bufferedImage.getHeight(), nil)
        return newBufferedImage
    end
    java_overload_classes(:fudge_j2) { [nil, nil] }
    

    # throws Exception
    def fudge_j3(bufferedImageArray, totalImages, ratio)
        ratio = ratio.to_f
        end_ = totalImages
        if bufferedImageArray.length < totalImages
            end_ = bufferedImageArray.length
        end
        fudgedBufferedImageArray = Array.new(end_, nil)
        index = 0
        while index < end_
            fudgedBufferedImageArray[index] = fudge(bufferedImageArray[index], ratio)
            index += 1
        end
        return fudgedBufferedImageArray
    end

    def fudge(*java_overload_args)
        return fudge_j2(*java_overload_args) if java_overload_args.length == 2
        return fudge_j3(*java_overload_args) if java_overload_args.length == 3
        raise ArgumentError, "No method fudge takes #{java_overload_args.length} arguments"
    end

    def self.instance()
        ImagesRatioUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_media_image_ImagesRatioUtil_instance) ? @@jfields_org_allbinary_media_image_ImagesRatioUtil_instance : nil
    end

    def self.instance=(value)
        ImagesRatioUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_media_image_ImagesRatioUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_media_image_ImagesRatioUtil_instance = ImagesRatioUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ImagesRatioUtil.java_static_fields
            return ImagesRatioUtil.const_get(name, false) if ImagesRatioUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonLabels, "org/allbinary/string/CommonLabels" unless const_defined?(:CommonLabels, false); end; end; end
autoload :ImageUtil, "org/allbinary/media/image/ImageUtil" unless const_defined?(:ImageUtil, false)

begin
    ImagesRatioUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

