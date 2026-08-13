# frozen_string_literal: true

module WorkloadPaths
  class Path1292
    INDEX = 1292
    MODEL_OFFSETS = [191, 181, 91, 77, 49, 112, 107, 32, 103, 198, 141].freeze
    SALT = 92176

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
