# frozen_string_literal: true

module WorkloadPaths
  class Path1140
    INDEX = 1140
    MODEL_OFFSETS = [139, 76, 143, 157, 177, 39, 36, 67, 52, 111].freeze
    SALT = 50541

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
