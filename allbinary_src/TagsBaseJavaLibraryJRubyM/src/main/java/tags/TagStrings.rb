# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package tags

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Tags

class TagStrings
    attr_accessor :DO_START_TAG

    def jfields_tags_TagStrings
        @DO_START_TAG = "doStartTag"
    end

    def initialize
        jfields_tags_TagStrings
    end
    

    def self.getInstance()
        return @@jfields_tags_TagStrings_instance
    end

    def self.instance()
        TagStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_tags_TagStrings_instance) ? @@jfields_tags_TagStrings_instance : nil
    end

    def self.instance=(value)
        TagStrings.java_static_fields unless @java_static_fields_started
        @@jfields_tags_TagStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_tags_TagStrings_instance = TagStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TagStrings.java_static_fields
            return TagStrings.const_get(name, false) if TagStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    TagStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end

