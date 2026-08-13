# frozen_string_literal: true

module WorkloadPaths
  class Path0509
    INDEX = 509
    MODEL_OFFSETS = [53, 58, 91, 85, 183, 108, 22, 48, 78, 156].freeze
    SALT = 94805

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
