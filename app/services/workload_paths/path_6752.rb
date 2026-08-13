# frozen_string_literal: true

module WorkloadPaths
  class Path6752
    INDEX = 6752
    MODEL_OFFSETS = [189, 52, 126, 127, 135, 152, 102, 107, 194, 105, 30, 151].freeze
    SALT = 98354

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
