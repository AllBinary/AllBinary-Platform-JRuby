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
# package org.allbinary.input.media.image

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Input; module Media; module Image

class InputImageType
    attr_accessor :name, :index

    def jfields_org_allbinary_input_media_image_InputImageType
        @name = nil unless instance_variable_defined?(:@name)
        @index = 0 unless instance_variable_defined?(:@index)
    end
    

    def initialize(name, index)
        jfields_org_allbinary_input_media_image_InputImageType
        @name = name
        @index = index
        TYPE_VECTOR.add(self)
        @@hashMap.put(self.getName(), self)
    end
    

    def toString()
        return "ImageType: " + (self.getName()).java_text
    end
    alias_method :to_s, :toString
    

    def getName()
        return @name
    end
    

    def self.getInstance(imageTypeString)
        return @@hashMap.get(imageTypeString)
    end
    

    def self.getAllAsVector()
        return TYPE_VECTOR
    end
    

    def getIndex()
        return @index
    end

    def self.hashMap()
        InputImageType.java_static_fields unless @java_static_fields_started
        return defined?(@@hashMap) ? @@hashMap : nil
    end

    def self.hashMap=(value)
        InputImageType.java_static_fields unless @java_static_fields_started
        @@hashMap = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@hashMap = ::Org::Allbinary::Logic::StdUtil.getInstance().createHashMap()
            const_set(:TYPE_VECTOR, ::Org::Allbinary::Util::BasicArrayListD.new())
            const_set(:CAPTURE, InputImageType.new("Capture", 0))
            const_set(:COMPARISON, InputImageType.new("Comparison", 1))
            const_set(:MOTION, InputImageType.new("Motion", 2))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:TYPE_VECTOR, :CAPTURE, :COMPARISON, :MOTION].include?(name)
            InputImageType.java_static_fields
            return InputImageType.const_get(name, false) if InputImageType.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end

begin
    InputImageType.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

