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
# package org.allbinary.util

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"

module ::Org; module Allbinary; module Util

class HashtableUtil
    attr_accessor :enumerationUtil

    def jfields_org_allbinary_util_HashtableUtil
        @enumerationUtil = EnumerationUtil.getInstance()
    end

    def initialize
        jfields_org_allbinary_util_HashtableUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_util_HashtableUtil_instance
    end
    

    def putAll(fromHashtable, hashtable)
        enumeration = fromHashtable.keys()
        keyCanBeNull = nil
        valueCanBeNull = nil
        while @enumerationUtil.hasMoreElements(enumeration)
            keyCanBeNull = @enumerationUtil.nextElement(enumeration)
            valueCanBeNull = hashtable.get(keyCanBeNull)
            if valueCanBeNull == nil
            else
                hashtable.put(keyCanBeNull, valueCanBeNull)
            end
        end
    end
    

    def getKeysAsArray(hashtable)
        objectArray = Array.new(hashtable.size(), nil)
        index = 0
        enumeration = hashtable.keys()
        while @enumerationUtil.hasMoreElements(enumeration)
            (java_aN66373 = objectArray; java_iN66373 = (jp = index; index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000); jp); java_aN66373[java_iN66373] = @enumerationUtil.nextElement(enumeration))
        end
        return objectArray
    end
    

    def getKeysAsList(hashtable)
        list = BasicArrayListS.new(hashtable.size())
        enumeration = hashtable.keys()
        while @enumerationUtil.hasMoreElements(enumeration)
            list.add(@enumerationUtil.nextElement(enumeration))
        end
        return list
    end

    def self.instance()
        HashtableUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_util_HashtableUtil_instance) ? @@jfields_org_allbinary_util_HashtableUtil_instance : nil
    end

    def self.instance=(value)
        HashtableUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_util_HashtableUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_util_HashtableUtil_instance = HashtableUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            HashtableUtil.java_static_fields
            return HashtableUtil.const_get(name, false) if HashtableUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :Enumeration, "java/util/Enumeration" unless const_defined?(:Enumeration, false); end; end
autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false)
autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false)
autoload :BasicArrayListS, "org/allbinary/util/BasicArrayListS" unless const_defined?(:BasicArrayListS, false)
autoload :EnumerationUtil, "org/allbinary/util/EnumerationUtil" unless const_defined?(:EnumerationUtil, false)

begin
    HashtableUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

