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
# package org.allbinary

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/Map"
# require "java/util/Set"

module ::Org; module Allbinary

#AndroidToJ2ME
class J2SEUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_J2SEUtil_instance
    end
    

    def getHashMapAsArray(hashMap)
        objectArray = hashMap.keySet().toArray()
        return objectArray
    end
    

    def getMapAsArray(map)
        objectArray = map.keySet().toArray()
        return objectArray
    end
    

    def getSetAsArray(set)
        objectArray = set.toArray()
        return objectArray
    end

    def self.instance()
        J2SEUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_J2SEUtil_instance) ? @@jfields_org_allbinary_J2SEUtil_instance : nil
    end

    def self.instance=(value)
        J2SEUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_J2SEUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_J2SEUtil_instance = J2SEUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            J2SEUtil.java_static_fields
            return J2SEUtil.const_get(name, false) if J2SEUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end

begin
    J2SEUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end

