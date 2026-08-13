# frozen_string_literal: true

module WorkloadPaths
  class Path1506
    INDEX = 1506
    MODEL_OFFSETS = [17, 105, 19, 81, 190, 77, 45, 102, 145, 70, 80].freeze
    SALT = 14495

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
