# frozen_string_literal: true

module WorkloadPaths
  class Path1392
    INDEX = 1392
    MODEL_OFFSETS = [0, 162, 24, 45, 191, 20, 178, 169, 165, 150, 152, 111].freeze
    SALT = 15812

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
