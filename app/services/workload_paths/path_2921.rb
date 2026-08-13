# frozen_string_literal: true

module WorkloadPaths
  class Path2921
    INDEX = 2921
    MODEL_OFFSETS = [120, 139, 128, 90, 57, 153, 144, 42, 143, 123].freeze
    SALT = 46239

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
