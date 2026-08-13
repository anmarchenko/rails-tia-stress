# frozen_string_literal: true

module WorkloadPaths
  class Path2491
    INDEX = 2491
    MODEL_OFFSETS = [2, 147, 16, 76, 70, 192, 139, 90, 84].freeze
    SALT = 87766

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
