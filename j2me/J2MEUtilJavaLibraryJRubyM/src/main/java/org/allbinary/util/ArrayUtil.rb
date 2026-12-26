# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.util

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"

module ::Org; module Allbinary; module Util

class ArrayUtil
    attr_accessor :mathUtil

    def jfields_org_allbinary_util_ArrayUtil
        @mathUtil = ::Org::Allbinary::Logic::MathPackage::MathUtil.getInstance()
    end

    def initialize
        jfields_org_allbinary_util_ArrayUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_util_ArrayUtil_instance
    end
    

    def copyOf(original, newLength)
        return self.copyOfType(original, newLength, original.class)
    end
    

    def copyOfType(original, newLength, newType)
        copy = Array.new(newLength, nil)
        ::JavaRuntime::Lang::System.arraycopy(original, 0, copy, 0, @mathUtil.min(original.length, newLength))
        return copy
    end
    

    def copyOfbyte(original, newLength)
        copy = (Array.new(newLength, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :B) }
        ::JavaRuntime::Lang::System.arraycopy(original, 0, copy, 0, @mathUtil.min(original.length, newLength))
        return copy
    end
    

    def copyOfshort(original, newLength)
        copy = (Array.new(newLength, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :S) }
        ::JavaRuntime::Lang::System.arraycopy(original, 0, copy, 0, @mathUtil.min(original.length, newLength))
        return copy
    end
    

    def copyOfint(original, newLength)
        copy = (Array.new(newLength, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :I) }
        ::JavaRuntime::Lang::System.arraycopy(original, 0, copy, 0, @mathUtil.min(original.length, newLength))
        return copy
    end
    

    def copyOflong(original, newLength)
        copy = (Array.new(newLength, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :J) }
        ::JavaRuntime::Lang::System.arraycopy(original, 0, copy, 0, @mathUtil.min(original.length, newLength))
        return copy
    end
    

    def copyOfchar(original, newLength)
        copy = (Array.new(newLength, "\0")).tap { |java_array| java_array.instance_variable_set(:@java_component, :C) }
        ::JavaRuntime::Lang::System.arraycopy(original, 0, copy, 0, @mathUtil.min(original.length, newLength))
        return copy
    end
    

    def copyOffloat(original, newLength)
        copy = (Array.new(newLength, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :F) }
        ::JavaRuntime::Lang::System.arraycopy(original, 0, copy, 0, @mathUtil.min(original.length, newLength))
        return copy
    end
    

    def copyOfdouble(original, newLength)
        copy = (Array.new(newLength, 0.0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :D) }
        ::JavaRuntime::Lang::System.arraycopy(original, 0, copy, 0, @mathUtil.min(original.length, newLength))
        return copy
    end
    

    def copyOfboolean(original, newLength)
        copy = (Array.new(newLength, false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        ::JavaRuntime::Lang::System.arraycopy(original, 0, copy, 0, @mathUtil.min(original.length, newLength))
        return copy
    end
    

    def reverse(intArray)
        length = ((((intArray.length - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        temp = 0
        size = (length).java_div(2)
        index = 0
        while index <= size
            temp = intArray[index]
            intArray[index] = intArray[length - index]
            intArray[length - index] = temp
            index = ((((index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def flip(intArray, width, height)
        length = ((((height - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        temp = 0
        index = 0
        rowIndex = 0
        y = 0
        while y <= (length).java_div(2)
            x = 0
            while x < width
                rowIndex = ((((((length - y) * width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                index = ((((x + (y * width)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                temp = intArray[index]
                intArray[index] = intArray[rowIndex + x]
                intArray[rowIndex + x] = temp
                x += 1
            end
            y = ((((y + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end
    

    def toStringFromTwoDimensionaArray(twoDimensionalIntArray)
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        endIndex = twoDimensionalIntArray.length
        endIndex2 = twoDimensionalIntArray[0].length
        index = 0
        while index < endIndex
            stringBuffer.append(commonSeps.BRACE_OPEN)
            index2 = 0
            while index2 < endIndex2
                stringBuffer.appendint(twoDimensionalIntArray[index][index2])
                stringBuffer.append(commonSeps.COMMA_SEP)
                index2 += 1
            end
            stringBuffer.append(commonSeps.BRACE_CLOSE)
            stringBuffer.append(commonSeps.NEW_LINE)
            index += 1
        end
        return stringBuffer.to_s
    end
    

    def toStringFromObjectArray(objectArray)
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        index = 0
        while index < objectArray.length
            stringBuffer.append(::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().toString(objectArray[index]))
            stringBuffer.append(commonSeps.COMMA_SEP)
            index += 1
        end
        return stringBuffer.to_s
    end
    

    def toStringFromByteArray(byteArray)
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        index = 0
        while index < byteArray.length
            stringBuffer.appendbyte(byteArray[index])
            stringBuffer.append(commonSeps.COMMA_SEP)
            index += 1
        end
        return stringBuffer.to_s
    end

    def self.instance()
        ArrayUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_util_ArrayUtil_instance) ? @@jfields_org_allbinary_util_ArrayUtil_instance : nil
    end

    def self.instance=(value)
        ArrayUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_util_ArrayUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_util_ArrayUtil_instance = ArrayUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ArrayUtil.java_static_fields
            return ArrayUtil.const_get(name, false) if ArrayUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module MathPackage; autoload :MathUtil, "org/allbinary/logic/math/MathUtil" unless const_defined?(:MathUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
require "java/lang/System"

begin
    ArrayUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

