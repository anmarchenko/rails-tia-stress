# frozen_string_literal: true

module WorkloadPaths
  class Path0019
    INDEX = 19
    MODEL_OFFSETS = [53, 186, 103, 124, 101, 151, 50, 18, 52, 156].freeze
    SALT = 54179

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
