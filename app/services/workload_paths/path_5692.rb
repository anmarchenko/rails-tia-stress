# frozen_string_literal: true

module WorkloadPaths
  class Path5692
    INDEX = 5692
    MODEL_OFFSETS = [172, 70, 136, 11, 46, 91, 13, 57].freeze
    SALT = 88981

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
