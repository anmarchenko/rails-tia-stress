# frozen_string_literal: true

module WorkloadPaths
  class Path3643
    INDEX = 3643
    MODEL_OFFSETS = [123, 194, 74, 146, 93, 16, 42, 31, 169, 95, 114].freeze
    SALT = 99343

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
