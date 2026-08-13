# frozen_string_literal: true

module WorkloadPaths
  class Path3821
    INDEX = 3821
    MODEL_OFFSETS = [20, 92, 151, 176, 63, 60, 147, 152, 130, 139].freeze
    SALT = 85042

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
