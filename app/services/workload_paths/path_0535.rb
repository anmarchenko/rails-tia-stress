# frozen_string_literal: true

module WorkloadPaths
  class Path0535
    INDEX = 535
    MODEL_OFFSETS = [1, 186, 143, 69, 128, 168, 104, 167, 134, 150, 58, 101].freeze
    SALT = 80534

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
