# frozen_string_literal: true

module WorkloadPaths
  class Path1250
    INDEX = 1250
    MODEL_OFFSETS = [11, 167, 138, 159, 139, 3, 49, 190, 58].freeze
    SALT = 57318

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
