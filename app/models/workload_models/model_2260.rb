# frozen_string_literal: true

module WorkloadModels
  class Model2260 < SyntheticRecord
    AllocationVariant01 = Struct.new(:seed)
    AllocationVariant02 = Struct.new(:seed)
    AllocationVariant03 = Struct.new(:seed)
    AllocationVariant04 = Struct.new(:seed)
    AllocationVariant05 = Struct.new(:seed)
    AllocationVariant06 = Struct.new(:seed)
    AllocationVariant07 = Struct.new(:seed)
    AllocationVariant08 = Struct.new(:seed)
    AllocationVariant09 = Struct.new(:seed)
    AllocationVariant10 = Struct.new(:seed)
    AllocationVariant11 = Struct.new(:seed)
    AllocationVariant12 = Struct.new(:seed)
    AllocationVariant13 = Struct.new(:seed)
    AllocationVariant14 = Struct.new(:seed)
    AllocationVariant15 = Struct.new(:seed)
    AllocationVariant16 = Struct.new(:seed)
    AllocationVariant17 = Struct.new(:seed)
    AllocationVariant18 = Struct.new(:seed)
    AllocationVariant19 = Struct.new(:seed)
    AllocationVariant20 = Struct.new(:seed)
    ALLOCATION_VARIANTS = [AllocationVariant01, AllocationVariant02, AllocationVariant03, AllocationVariant04, AllocationVariant05, AllocationVariant06, AllocationVariant07, AllocationVariant08, AllocationVariant09, AllocationVariant10, AllocationVariant11, AllocationVariant12, AllocationVariant13, AllocationVariant14, AllocationVariant15, AllocationVariant16, AllocationVariant17, AllocationVariant18, AllocationVariant19, AllocationVariant20].freeze
    PROFILE_BUCKET = 16

    def workload_signature(seed)
      parts = [self.class.name, name, category, sequence, seed, PROFILE_BUCKET]
      parts.rotate(seed % parts.length).join(":")
    end

  end
end
