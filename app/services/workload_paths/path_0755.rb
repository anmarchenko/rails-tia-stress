# frozen_string_literal: true

module WorkloadPaths
  class Path0755
    INDEX = 755
    MODEL_OFFSETS = [37, 193, 71, 89, 70, 9, 183, 73, 100, 149, 154, 196].freeze
    SALT = 76641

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
