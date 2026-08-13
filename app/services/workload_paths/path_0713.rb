# frozen_string_literal: true

module WorkloadPaths
  class Path0713
    INDEX = 713
    MODEL_OFFSETS = [50, 6, 107, 99, 192, 22, 77, 124, 73, 112, 179, 150].freeze
    SALT = 46459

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
