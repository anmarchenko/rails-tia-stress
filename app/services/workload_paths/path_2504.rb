# frozen_string_literal: true

module WorkloadPaths
  class Path2504
    INDEX = 2504
    MODEL_OFFSETS = [37, 187, 44, 103, 97, 162, 51].freeze
    SALT = 29727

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
