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
# package org.allbinary.graphics.j2me.workarea.canvas

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module J2me; module Workarea; module Canvas

class CanvasTreeLabel
    attr_accessor :label

    def jfields_org_allbinary_graphics_j2me_workarea_canvas_CanvasTreeLabel
        @label = nil unless instance_variable_defined?(:@label)
    end
    

    def initialize(str)
        jfields_org_allbinary_graphics_j2me_workarea_canvas_CanvasTreeLabel
        @label = str
    end
    

    def toString()
        return @label
    end
    alias_method :to_s, :toString
end

end; end; end; end; end; end

