# frozen_string_literal: true

module WorkloadPaths
  class Path6506
    INDEX = 6506
    MODEL_OFFSETS = [64, 198, 93, 91, 162, 105, 66, 146, 32, 35].freeze
    SALT = 83095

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
