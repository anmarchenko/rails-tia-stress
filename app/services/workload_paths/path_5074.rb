# frozen_string_literal: true

module WorkloadPaths
  class Path5074
    INDEX = 5074
    MODEL_OFFSETS = [113, 170, 162, 103, 26, 62, 67, 32, 13, 150, 73].freeze
    SALT = 42242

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
