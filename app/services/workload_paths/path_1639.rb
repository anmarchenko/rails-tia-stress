# frozen_string_literal: true

module WorkloadPaths
  class Path1639
    INDEX = 1639
    MODEL_OFFSETS = [19, 135, 43, 186, 133, 111, 38, 3, 63, 89].freeze
    SALT = 11824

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
