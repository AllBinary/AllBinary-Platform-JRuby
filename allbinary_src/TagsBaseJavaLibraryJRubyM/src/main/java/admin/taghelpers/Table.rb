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
# package admin.taghelpers

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "admin/taghelpers/TableInterface"

module ::Admin; module Taghelpers

class Table
    include TableInterface
    attr_accessor :commonStrings

    def jfields_admin_taghelpers_Table
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
    end

    def initialize
        jfields_admin_taghelpers_Table
    end
    

    # throws Exception
    def drop()
        raise RuntimeError.new()
    end
    java_overload :drop, 0
    

    # throws Exception
    def create()
        raise RuntimeError.new()
    end
    java_overload :create, 0
    

    # throws Exception
    def restore()
        raise RuntimeError.new()
    end
    java_overload :restore, 0
    

    # throws Exception
    def backup()
        raise RuntimeError.new()
    end
    java_overload :backup, 0
    

    # throws Exception
    def insert()
        raise RuntimeError.new()
    end
    java_overload :insert, 0
    

    # throws Exception
    def delete()
        raise RuntimeError.new()
    end
    java_overload :delete, 0
    

    # throws Exception
    def update()
        raise RuntimeError.new()
    end
    java_overload :update, 0
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end

end; end

