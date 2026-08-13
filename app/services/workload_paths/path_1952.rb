# frozen_string_literal: true

module WorkloadPaths
  class Path1952
    INDEX = 1952
    MODEL_OFFSETS = [186, 151, 79, 96, 33, 142, 26, 38, 110].freeze
    SALT = 87759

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
