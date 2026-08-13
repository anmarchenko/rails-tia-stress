# frozen_string_literal: true

module WorkloadPaths
  class Path1799
    INDEX = 1799
    MODEL_OFFSETS = [7, 55, 110, 20, 198, 0, 192].freeze
    SALT = 59787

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
