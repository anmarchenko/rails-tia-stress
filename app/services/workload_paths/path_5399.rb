# frozen_string_literal: true

module WorkloadPaths
  class Path5399
    INDEX = 5399
    MODEL_OFFSETS = [99, 169, 177, 197, 138, 44, 198, 132, 145, 34].freeze
    SALT = 66116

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
