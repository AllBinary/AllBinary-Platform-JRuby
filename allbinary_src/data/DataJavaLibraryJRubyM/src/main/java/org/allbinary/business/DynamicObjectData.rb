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
# package org.allbinary.business

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business

class DynamicObjectData
    

    def initialize()
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:NAME, "DYNAMICCOMPONENT_NAME")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NAME].include?(name)
            DynamicObjectData.java_static_fields
            return DynamicObjectData.const_get(name, false) if DynamicObjectData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    DynamicObjectData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

