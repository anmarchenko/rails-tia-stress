# frozen_string_literal: true

module WorkloadPaths
  class Path1402
    INDEX = 1402
    MODEL_OFFSETS = [113, 49, 93, 160, 1, 68, 182, 58].freeze
    SALT = 71677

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
