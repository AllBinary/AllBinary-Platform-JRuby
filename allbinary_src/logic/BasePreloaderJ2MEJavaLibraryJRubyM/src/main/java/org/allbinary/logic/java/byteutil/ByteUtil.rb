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
# package org.allbinary.logic.java.byteutil

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Java; module Byteutil

class ByteUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_java_byteutil_ByteUtil_instance
    end
    

    def initialize()
    end
    

    def xor(array, mask)
        bytes = (Array.new(array.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :B) }
        size = array.length
        index = 0
        currentByte = 0
        while index < size
            currentByte = array[index]
            bytes[index] = ((((currentByte ^ mask)).to_i + 128) % 256 - 128)
            index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return bytes
    end
    

    def not_(array)
        bytes = (Array.new(array.length, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :B) }
        size = array.length
        index = 0
        while index < size
            bytes[index] = (((~array[index]).to_i + 128) % 256 - 128)
            index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
        return bytes
    end
    

    def xorByte(array, index)
        mask = 0
        if index == 0
            mask = 1
        end
        if index == 1
            mask = 2
        end
        if index == 2
            mask = 4
        end
        if index == 3
            mask = 8
        end
        if index == 4
            mask = 16
        end
        if index == 5
            mask = 32
        end
        if index == 6
            mask = 64
        end
        if index == 7
            mask = (((-127).to_i + 128) % 256 - 128)
        end
        return self.xor(array, mask)
    end
    

    def compare(newByteArray, oldByteArray)
        if newByteArray.length != oldByteArray.length
            return false
        else
        end
        size = newByteArray.length
        index = 0
        while index < size
            if newByteArray[index] != oldByteArray[index]
                return false
            end
            index += 1
        end
        return true
    end
    

    def compareWithStats(newByteArray, newSize, oldByteArray, stats)
        if newSize != oldByteArray.length
            stats[0] = -1
            stats[2] = newSize
            stats[3] = oldByteArray.length
            return false
        else
            stats[0] = newSize
        end
        stats[1] = 0
        size = newSize
        index = 0
        while index < size
            if newByteArray[index] != oldByteArray[index]
                return false
            end
            stats[1] = ((((stats[1] + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            index += 1
        end
        return true
    end

    def self.instance()
        ByteUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_java_byteutil_ByteUtil_instance) ? @@jfields_org_allbinary_logic_java_byteutil_ByteUtil_instance : nil
    end

    def self.instance=(value)
        ByteUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_java_byteutil_ByteUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_java_byteutil_ByteUtil_instance = ByteUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ByteUtil.java_static_fields
            return ByteUtil.const_get(name, false) if ByteUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ByteUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

