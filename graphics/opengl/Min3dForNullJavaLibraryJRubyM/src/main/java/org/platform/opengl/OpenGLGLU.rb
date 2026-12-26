# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.platform.opengl

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Platform; module Opengl

class OpenGLGLU
    

    def self.getInstance()
        return @@jfields_org_platform_opengl_OpenGLGLU_instance
    end
    

    def gluLookAt(gl, eyeX, eyeY, eyeZ, centerX, centerY, centerZ, upX, upY, upZ)
        eyeX = eyeX.to_f
        eyeY = eyeY.to_f
        eyeZ = eyeZ.to_f
        centerX = centerX.to_f
        centerY = centerY.to_f
        centerZ = centerZ.to_f
        upX = upX.to_f
        upY = upY.to_f
        upZ = upZ.to_f
        raise RuntimeError.new()
    end
    

    def gluProject(gl, objX, objY, objZ, model, modelOffset, project, projectOffset, view, viewOffset, win, winOffset)
        objX = objX.to_f
        objY = objY.to_f
        objZ = objZ.to_f
        raise RuntimeError.new()
    end
    

    def gluUnProject(gl, winX, winY, winZ, model, modelOffset, project, projectOffset, view, viewOffset, obj, objOffset)
        winX = winX.to_f
        winY = winY.to_f
        winZ = winZ.to_f
        raise RuntimeError.new()
    end
    

    def glFrustumf(gl, lt, rt, btm, top, zNear, zFar)
        lt = lt.to_f
        rt = rt.to_f
        btm = btm.to_f
        top = top.to_f
        zNear = zNear.to_f
        zFar = zFar.to_f
        raise RuntimeError.new()
    end

    def self.instance()
        OpenGLGLU.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_platform_opengl_OpenGLGLU_instance) ? @@jfields_org_platform_opengl_OpenGLGLU_instance : nil
    end

    def self.instance=(value)
        OpenGLGLU.java_static_fields unless @java_static_fields_started
        @@jfields_org_platform_opengl_OpenGLGLU_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_platform_opengl_OpenGLGLU_instance = OpenGLGLU.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            OpenGLGLU.java_static_fields
            return OpenGLGLU.const_get(name, false) if OpenGLGLU.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Javax; module Microedition; module Khronos; module Opengles; autoload :GL10, "javax/microedition/khronos/opengles/GL10" unless const_defined?(:GL10, false); end; end; end; end

begin
    OpenGLGLU.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

