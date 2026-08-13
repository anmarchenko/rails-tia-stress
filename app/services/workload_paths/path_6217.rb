# frozen_string_literal: true

module WorkloadPaths
  class Path6217
    INDEX = 6217
    MODEL_OFFSETS = [16, 160, 18, 26, 119, 105, 57, 77, 31, 14].freeze
    SALT = 47684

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
