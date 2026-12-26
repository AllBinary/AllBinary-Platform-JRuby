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
# package org.allbinary.opengles

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Opengles

class GLUtil
    attr_accessor :BYTES_PER_FLOAT, :NULL_FLOAT_BUFFER

    def jfields_org_allbinary_opengles_GLUtil
        @BYTES_PER_FLOAT = 4
        @NULL_FLOAT_BUFFER = ::JavaRuntime::Nio::ByteBuffer.allocateDirect(0).asFloatBuffer()
    end

    def initialize
        jfields_org_allbinary_opengles_GLUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_opengles_GLUtil_instance
    end
    

    def makeFloatBuffer3(p_a, p_b, p_c)
        p_a = p_a.to_f
        p_b = p_b.to_f
        p_c = p_c.to_f
        b = ::JavaRuntime::Nio::ByteBuffer.allocateDirect(((((3 * @BYTES_PER_FLOAT) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        b.order(::JavaRuntime::Nio::ByteOrder.nativeOrder())
        buffer = b.asFloatBuffer()
        buffer.put(p_a)
        buffer.put(p_b)
        buffer.put(p_c)
        self.position(buffer, 0)
        return buffer
    end
    

    def makeFloatBuffer4(p_a, p_b, p_c, p_d)
        p_a = p_a.to_f
        p_b = p_b.to_f
        p_c = p_c.to_f
        p_d = p_d.to_f
        b = ::JavaRuntime::Nio::ByteBuffer.allocateDirect(((((4 * @BYTES_PER_FLOAT) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
        b.order(::JavaRuntime::Nio::ByteOrder.nativeOrder())
        buffer = b.asFloatBuffer()
        buffer.put(p_a)
        buffer.put(p_b)
        buffer.put(p_c)
        buffer.put(p_d)
        self.position(buffer, 0)
        return buffer
    end
    

    def makeFloatBuffer(byteBuffer)
        b = ::JavaRuntime::Nio::ByteBuffer.allocateDirect(byteBuffer.limit() * @BYTES_PER_FLOAT)
        b.order(::JavaRuntime::Nio::ByteOrder.nativeOrder())
        buffer = b.asFloatBuffer()
        unsigned = 0
        v = 0.0
        while byteBuffer.hasRemaining()
            unsigned = (byteBuffer.get()) & 0xFF
            v = ((unsigned).to_f) / 255.0
            buffer.put(v)
        end
        self.position(buffer, 0)
        return buffer
    end
    

    def position(buffer, newPosition)
        return buffer.position(newPosition)
    end
    

    def rotateUVs(uvs, angleDegrees, pivotU, pivotV)
        angleDegrees = angleDegrees.to_f
        pivotU = pivotU.to_f
        pivotV = pivotV.to_f
        angleRad = ((angleDegrees) * Math::PI / 180)
        cosA = Math.cos(angleRad)
        sinA = Math.sin(angleRad)
        i = 0
        while i < uvs.length
            u = uvs[i]
            v = uvs[i + 1]
            du = u - pivotU
            dv = v - pivotV
            ru = (du * cosA - dv * sinA) + pivotU
            rv = (du * sinA + dv * cosA) + pivotV
            uvs[i] = ru
            uvs[i + 1] = rv
            i = ((((i + 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        end
    end

    def self.instance()
        GLUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_opengles_GLUtil_instance) ? @@jfields_org_allbinary_opengles_GLUtil_instance : nil
    end

    def self.instance=(value)
        GLUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_opengles_GLUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_opengles_GLUtil_instance = GLUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GLUtil.java_static_fields
            return GLUtil.const_get(name, false) if GLUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Nio; autoload :Buffer, "java/nio/Buffer" unless const_defined?(:Buffer, false); end; end
module ::JavaRuntime; module Nio; autoload :ByteBuffer, "java/nio/ByteBuffer" unless const_defined?(:ByteBuffer, false); end; end
module ::JavaRuntime; module Nio; autoload :ByteOrder, "java/nio/ByteOrder" unless const_defined?(:ByteOrder, false); end; end
module ::JavaRuntime; module Nio; autoload :FloatBuffer, "java/nio/FloatBuffer" unless const_defined?(:FloatBuffer, false); end; end

begin
    GLUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

