# frozen_string_literal: true

module WorkloadPaths
  class Path1656
    INDEX = 1656
    MODEL_OFFSETS = [186, 31, 35, 43, 127, 55, 160, 10, 103, 22, 173, 112].freeze
    SALT = 16880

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
