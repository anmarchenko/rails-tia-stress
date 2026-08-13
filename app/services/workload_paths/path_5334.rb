# frozen_string_literal: true

module WorkloadPaths
  class Path5334
    INDEX = 5334
    MODEL_OFFSETS = [148, 15, 161, 2, 121, 6, 174, 173, 43, 76, 167, 133].freeze
    SALT = 66654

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
