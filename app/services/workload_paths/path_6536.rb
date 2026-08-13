# frozen_string_literal: true

module WorkloadPaths
  class Path6536
    INDEX = 6536
    MODEL_OFFSETS = [105, 52, 124, 141, 183, 110, 127, 126, 135, 136, 38].freeze
    SALT = 52153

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
