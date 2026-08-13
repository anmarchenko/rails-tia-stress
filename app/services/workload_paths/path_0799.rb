# frozen_string_literal: true

module WorkloadPaths
  class Path0799
    INDEX = 799
    MODEL_OFFSETS = [113, 198, 155, 55, 61, 177, 73].freeze
    SALT = 84802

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
