# frozen_string_literal: true

module WorkloadPaths
  class Path5946
    INDEX = 5946
    MODEL_OFFSETS = [108, 158, 127, 23, 182, 82, 145].freeze
    SALT = 79467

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
