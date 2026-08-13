# frozen_string_literal: true

module WorkloadPaths
  class Path0899
    INDEX = 899
    MODEL_OFFSETS = [6, 174, 98, 57, 111, 19, 169, 54, 142].freeze
    SALT = 69216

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
