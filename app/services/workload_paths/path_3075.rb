# frozen_string_literal: true

module WorkloadPaths
  class Path3075
    INDEX = 3075
    MODEL_OFFSETS = [143, 14, 89, 148, 157, 66, 162, 54, 107, 74, 3].freeze
    SALT = 98758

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
