# frozen_string_literal: true

module WorkloadPaths
  class Path0862
    INDEX = 862
    MODEL_OFFSETS = [61, 82, 182, 71, 22, 144, 178, 25, 57, 73].freeze
    SALT = 49280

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
