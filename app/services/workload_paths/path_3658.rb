# frozen_string_literal: true

module WorkloadPaths
  class Path3658
    INDEX = 3658
    MODEL_OFFSETS = [93, 150, 121, 53, 15, 4, 166, 76, 73, 57].freeze
    SALT = 93976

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
